From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcalib: 0.11 -> 0.12
Date: Mon, 07 Dec 2026 21:51:13 +0000
Message-ID: <598964.patch.506be4823023@nixpkgs.nixlore.dev>
In-Reply-To: <598964@nixpkgs.nixlore.dev>
References: <598964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598964/commits/506be48230233c84b931891b63f313e498e4bba9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/xc/xcalib/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index 7bade8caa6be..f036be87043d 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -8,28 +8,20 @@
   libxxf86vm,
   libxrandr,
   samurai,
-  fetchpatch,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcalib";
-  version = "0.11";
+  version = "0.12";
 
   src = fetchFromCodeberg {
     owner = "OpenICC";
     repo = "xcalib";
     tag = finalAttrs.version;
-    hash = "sha256-o0pizV4Qrb9wfVKVNH2Ifb9tr7N7iveVHQB39WVCl8w=";
+    hash = "sha256-7b31BV+n9gBYOHR2Dzaocb3AUDvOlDp7brEM1d0IN8c=";
   };
 
-  patches = [
-    # bump min cmake to v3.5
-    (fetchpatch {
-      url = "https://codeberg.org/OpenICC/xcalib/commit/e8566ead8c043b5f0003c3613b91deab6430eac8.patch";
-      hash = "sha256-gZc4itfsP5T68ZucdYJWJ4sL11xFaw5ePABsmEYHxrU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -42,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     samurai
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Tiny monitor calibration loader for X and MS-Windows";
