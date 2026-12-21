From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linuxPackages.jool: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:02 +0000
Message-ID: <605532.patch.f194b8998ddb@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/f194b8998ddb6d3f39f7a2588062975c0c68ced0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/jool/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/jool/default.nix b/pkgs/os-specific/linux/jool/default.nix
index ce51323cffe4..da4b0fbf9088 100644
--- a/pkgs/os-specific/linux/jool/default.nix
+++ b/pkgs/os-specific/linux/jool/default.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
   hardeningDisable = [ "pic" ];
 
@@ -35,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "-C src/mod"
+    "-C"
+    "src/mod"
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
