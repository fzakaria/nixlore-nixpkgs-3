From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] optee-client: 4.7.0 -> 4.11.0
Date: Mon, 14 Dec 2026 00:27:34 +0000
Message-ID: <602133.patch.0d24e0ffe1d5@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/0d24e0ffe1d5073b74479030d2bcecb932a153aa
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002734.FcbyTrPbjQCjTx_vZ9uOyTbXujx519rhKV4i9B-ZCWw@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/op/optee-client/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/optee-client/package.nix b/pkgs/by-name/op/optee-client/package.nix
index a693484b37e3..fdd74902e7b1 100644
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
     rev = finalAttrs.version;
-    hash = "sha256-MZPT3GbAInFGL0OZH1aCDTdmd95LsI8RmpbtPE0fp4s=";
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
