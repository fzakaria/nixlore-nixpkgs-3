From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] below: fix build with LLVM 22
Date: Sat, 26 Dec 2026 20:32:36 +0000
Message-ID: <607759.patch.54fda16bc697@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/54fda16bc6979b659f5281554bdd4278cd516606
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull in an upstream commit that fixes a compilation, as
-Wincompatible-pointer-types is an error in LLVM 22 instead of just a
warning.
---
 pkgs/by-name/be/below/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/below/package.nix b/pkgs/by-name/be/below/package.nix
index 7b57b860120e..6e8c0a05fade 100644
--- a/pkgs/by-name/be/below/package.nix
+++ b/pkgs/by-name/be/below/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   rustPlatform,
   clang,
   pkg-config,
@@ -23,6 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8+8mBbQSFPcjfBB7y+dgyno+EW82ojhPNxx836gCMik=";
 
+  patches = [
+    (fetchpatch2 {
+      name = "below-fix-llvm-22-build.patch";
+      url = "https://github.com/facebookincubator/below/commit/1fa6d036eb8fb9acd3a79c2eb393f1e2f5bd9448.patch?full_index=1";
+      hash = "sha256-IYvWz1Ajm+KSA+D5zZTorW2oMnp17rVBtpEu9Tsa0RU=";
+    })
+  ];
+
   prePatch = ''
     sed -i "s,ExecStart=.*/bin,ExecStart=$out/bin," etc/below.service
   '';
