From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] optee-client: 4.7.0 -> 4.11.0
Date: Mon, 14 Dec 2026 00:27:34 +0000
Message-ID: <602133.patch.0b77b1d4d307@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/0b77b1d4d3075c2b1921227e85d536fbbe272c10
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002734.-ZKwzsKKhWQJ0XQfleOYF9NcG6UjNTHsxBXOowiOXxk@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/op/optee-client/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/optee-client/package.nix b/pkgs/by-name/op/optee-client/package.nix
index a693484b37e3..78fb1bfc9723 100644
--- a/pkgs/by-name/op/optee-client/package.nix
+++ b/pkgs/by-name/op/optee-client/package.nix
@@ -3,6 +3,7 @@
   isNixOS ? true,
   lib,
   libuuid,
+  nix-update-script,
   pkg-config,
   stdenv,
   which,
@@ -10,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "optee-client";
-  version = "4.7.0";
+  version = "4.11.0";
 
   src = fetchFromGitHub {
     owner = "OP-TEE";
     repo = "optee_client";
-    rev = finalAttrs.version;
-    hash = "sha256-MZPT3GbAInFGL0OZH1aCDTdmd95LsI8RmpbtPE0fp4s=";
+    tag = finalAttrs.version;
+    hash = "sha256-lHn7gOvFU7ZF7IjouVLaGrAN2h0f6imCJiMTDO6y0/Y=";
   };
 
   outputs = [
@@ -57,15 +58,17 @@ stdenv.mkDerivation (finalAttrs: {
     mv "$out/include" "$dev"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Normal world client for OPTEE OS";
     homepage = "https://github.com/OP-TEE/optee_client";
     changelog = "https://github.com/OP-TEE/optee_client/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.jmbaur ];
-    platforms = [
-      "aarch64-linux"
-      "armv7l-linux"
+    maintainers = [
+      lib.maintainers.jmbaur
+      lib.maintainers.dmfrpro
     ];
+    platforms = lib.platforms.linux;
   };
 })
