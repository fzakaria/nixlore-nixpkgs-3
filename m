From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsecret: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:59:34 +0000
Message-ID: <603385.patch.3d8292bb6b99@nixpkgs.nixlore.dev>
In-Reply-To: <603385@nixpkgs.nixlore.dev>
References: <603385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603385/commits/3d8292bb6b997c1ba7e9f7cad96417a721d8755c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsecret/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 7f0ece534315..1d97a2280b22 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -133,6 +133,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "crypto" "gnutls")
     # interactive test environment relies on dbus-run-session
     (lib.mesonEnable "test_setup" finalAttrs.finalPackage.doCheck)
+  ]
+  ++ lib.optionals abrmdSupport [
+    # Add dependencies on TCTI modules required for user‐space TPM resource
+    # manager support so that they can be loaded at run time through dlopen().
+    "-Dc_link_args=-Wl,--push-state,--no-as-needed -ltss2-tcti-tabrmd -ltss2-tcti-device -Wl,--pop-state"
   ];
 
   doCheck = stdenv.hostPlatform.isLinux && withIntrospection;
@@ -147,12 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       "exe_wrapper: [dbus_run_session, '--config-file=${dbus}/share/dbus-1/session.conf'${lib.optionalString withTpm2Tss ", '${lib.getExe tpm-emu}'"}],"
   '';
 
-  preConfigure = lib.optionalString abrmdSupport ''
-    # Add dependencies on TCTI modules required for user‐space TPM resource
-    # manager support so that they can be loaded at run time through dlopen().
-    mesonFlagsArray+=("-Dc_link_args=-Wl,--push-state,--no-as-needed -ltss2-tcti-tabrmd -ltss2-tcti-device -Wl,--pop-state")
-  '';
-
   preCheck = ''
     # Our gobject-introspection patches make the shared library paths absolute
     # in the GIR files. When running tests, the library is not yet installed,
@@ -214,6 +213,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for storing and retrieving passwords and other secrets";
     homepage = "https://gitlab.gnome.org/GNOME/libsecret";
