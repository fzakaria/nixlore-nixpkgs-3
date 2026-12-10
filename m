From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: drop bundled slim lib in favor of package variant
Date: Thu, 10 Dec 2026 21:52:56 +0000
Message-ID: <600514.patch.505c36366b86@nixpkgs.nixlore.dev>
In-Reply-To: <600514@nixpkgs.nixlore.dev>
References: <600514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600514/commits/505c36366b868f1a19ee5d0fe8b8c4f11652c9cb
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/600029 we removed unbound from
the default gnutls build. Only for gnutls unbound's library was built
with nettle instead of openssl using the `withSlibLib` arg. This was
quite hacky and wasn't really needed for other use cases.

This change drops support for `withSlimLib` and replaces it with
a `slimLibOnly` option that omits building the daemon or any of the
tools.

To make this special version of libunbound easy to consume, the
attribute `unboundSlimLib` is added. When gnutls is now build with DANE
support, it consumes `unboundSlimLib` instead of `unbound`.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/gn/gnutls/package.nix         |  4 +-
 pkgs/by-name/un/unbound/package.nix        | 64 +++++++++++-----------
 pkgs/by-name/un/unboundSlimLib/package.nix |  5 ++
 3 files changed, 38 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/un/unboundSlimLib/package.nix

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 7be4c91d7fcf..2cf6e213f700 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -12,7 +12,7 @@
   libiconv,
   texinfo,
   withDane ? false,
-  unbound,
+  unboundSlimLib,
   dns-root-data,
   gettext,
   util-linuxMinimal,
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withP11-kit p11-kit
   ++ lib.optional (tpmSupport && stdenv.hostPlatform.isLinux) trousers
   ++ lib.optional withLeancrypto leancrypto
-  ++ lib.optionals withDane [ unbound ];
+  ++ lib.optionals withDane [ unboundSlimLib ];
 
   nativeBuildInputs = [
     perl
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 736a2d50550f..ab174db7f46a 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -42,7 +42,7 @@
   withRedis ? false,
   # Avoid .lib depending on lib.getLib openssl
   # The build gets a little hacky, so in some cases we disable this approach.
-  withSlimLib ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl && !withDNSTAP && !withDoQ,
+  withSlimLib ? false,
   # enable support for python plugins in unbound: note this is distinct from pyunbound
   # see https://unbound.docs.nlnetlabs.nl/en/latest/developer/python-modules.html
   withPythonModule ? false,
@@ -50,6 +50,7 @@
   withDynlibModule ? false,
   withLto ? !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW,
   withMakeWrapper ? !stdenv.hostPlatform.isMinGW,
+  slimLibOnly ? false, # used by gnutls to avoid openssl
   libnghttp2,
   ngtcp2,
 
@@ -63,6 +64,8 @@
 assert lib.assertMsg (
   !withDoQ || lib.versionAtLeast openssl.version "3.5.0"
 ) "unbound: withDoQ requires OpenSSL with QUIC support (OpenSSL >= 3.5)";
+assert lib.assertMsg (!withSlimLib)
+  "unbound: withSlimLib is not supported anymore. Use slimLibOnly for a library-only build that doesn't pull in openssl";
 stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
   version = "1.26.3";
@@ -106,12 +109,12 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   buildInputs = [
-    openssl
-    nettle
     expat
     libevent
     bashNonInteractive
   ]
+  ++ lib.optionals (!slimLibOnly) [ openssl ]
+  ++ lib.optionals slimLibOnly [ nettle ]
   ++ lib.optionals withSystemd [ systemdLibs ]
   ++ lib.optionals withDNSTAP [ protobufc ]
   ++ lib.optionals withDoH [ libnghttp2 ]
@@ -123,7 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   configureFlags = [
-    "--with-ssl=${openssl.dev}"
     "--with-libexpat=${expat.dev}"
     "--with-libevent=${libevent.dev}"
     "--localstatedir=/var"
@@ -136,6 +138,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!withLto) [
     "--disable-flto"
   ]
+  ++ lib.optionals (!slimLibOnly) [
+    "--with-ssl=${openssl.dev}"
+  ]
+  ++ lib.optionals slimLibOnly [
+    "--with-nettle=${nettle.dev}"
+    "--with-libunbound-only"
+  ]
   ++ lib.optionals withSystemd [
     "--enable-systemd"
   ]
@@ -189,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
       sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
     '';
 
-  doCheck = true;
+  doCheck = !slimLibOnly;
 
   postPatch = lib.optionalString withPythonModule ''
     substituteInPlace Makefile.in \
@@ -198,35 +207,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "configfile=\${out}/etc/unbound/unbound.conf" ];
 
-  postInstall = ''
-    make unbound-event-install
-  ''
-  + lib.optionalString withMakeWrapper ''
-    wrapProgram $out/bin/unbound-control-setup \
-      --prefix PATH : ${lib.makeBinPath [ openssl ]}
-  ''
-  + lib.optionalString (withMakeWrapper && withPythonModule) ''
-    wrapProgram $out/bin/unbound \
-      --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-      --argv0 $out/bin/unbound
-  '';
+  postInstall = lib.optionalString (!slimLibOnly) (
+    ''
+      make unbound-event-install
+    ''
+    + lib.optionalString withMakeWrapper ''
+      wrapProgram $out/bin/unbound-control-setup \
+        --prefix PATH : ${lib.makeBinPath [ openssl ]}
+    ''
+    + lib.optionalString (withMakeWrapper && withPythonModule) ''
+      wrapProgram $out/bin/unbound \
+        --prefix PYTHONPATH : "$out/${python.sitePackages}" \
+        --argv0 $out/bin/unbound
+    ''
+  );
 
+  # get rid of runtime dependencies on $dev outputs
   preFixup =
-    lib.optionalString withSlimLib
-      # Build libunbound again, but only against nettle instead of openssl.
-      # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
-      ''
-        appendToVar configureFlags "--with-nettle=${nettle.dev}"
-        appendToVar configureFlags "--with-libunbound-only"
-        configurePhase
-        buildPhase
-        if [ -n "$doCheck" ]; then
-            checkPhase
-        fi
-        installPhase
-      ''
-    # get rid of runtime dependencies on $dev outputs
-    + ''substituteInPlace "$lib/lib/libunbound.la" ''
+    ''substituteInPlace "$lib/lib/libunbound.la" ''
     + lib.concatMapStrings (
       pkg:
       lib.optionalString (
@@ -238,7 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   versionCheckProgramArg = "-V";
-  doInstallCheck = true;
+  doInstallCheck = !slimLibOnly;
 
   passthru = {
     updateScript = nix-update-script {
diff --git a/pkgs/by-name/un/unboundSlimLib/package.nix b/pkgs/by-name/un/unboundSlimLib/package.nix
new file mode 100644
index 000000000000..f71581d9013d
--- /dev/null
+++ b/pkgs/by-name/un/unboundSlimLib/package.nix
@@ -0,0 +1,5 @@
+{ unbound, ... }@args:
+unbound.override {
+  slimLibOnly = true;
+}
+// removeAttrs args [ "unbound" ]
