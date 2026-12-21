From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnbd: enable strictDeps
Date: Mon, 21 Dec 2026 12:48:20 +0000
Message-ID: <605509.patch.d9548d16d18f@nixpkgs.nixlore.dev>
In-Reply-To: <605509@nixpkgs.nixlore.dev>
References: <605509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605509/commits/d9548d16d18feef8e18781d91d9b1912a0e44862
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index 4dcb431a6b8b..22b37653cf3f 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -5,6 +5,7 @@
   bash-completion,
   pkg-config,
   perl,
+  bashNonInteractive,
   buildPythonBindings ? false,
   buildOcamlBindings ? false,
   disableFuse ? stdenv.hostPlatform.isDarwin,
@@ -26,8 +27,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    bash-completion
     pkg-config
+    gnutls # certtool, psktool
     perl
     autoreconfHook
   ]
@@ -41,11 +42,16 @@ stdenv.mkDerivation rec {
   );
 
   buildInputs = [
+    bashNonInteractive
+    bash-completion
     gnutls
     libxml2
   ]
+  ++ lib.optionals buildPythonBindings [ python3 ]
   ++ lib.optionals (!disableFuse) [ fuse3 ];
 
+  strictDeps = true;
+
   postPatch = lib.optionalString buildOcamlBindings ''
     substituteInPlace ocaml/Makefile.am \
         --replace-fail '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib'
