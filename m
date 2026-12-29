From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-cli: 0.42.0 -> 0.44.0
Date: Tue, 29 Dec 2026 03:44:00 +0000
Message-ID: <608794.patch.dcc3c17dae41@nixpkgs.nixlore.dev>
In-Reply-To: <608794@nixpkgs.nixlore.dev>
References: <608794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608794/commits/dcc3c17dae4129b8220a132f14b7cd764f424668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index 48ea0f050fc3..e72ec5e3a801 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cook-cli";
-  version = "0.42.0";
+  version = "0.44.0";
 
   src = fetchFromGitHub {
     owner = "cooklang";
     repo = "cookcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iY3CPzRPbIMzx/MmDr05ctCsbvmoFd1WitWb596KKTA=";
+    hash = "sha256-QlX85bsYQk8fEfTU8TPbvDDsFieXXPD5YrXKN4qWRjc=";
   };
 
-  cargoHash = "sha256-ZEFBZM1n4Glyl/0rvqzeCneYWBKNKe+V3hmNgtIkH/k=";
+  cargoHash = "sha256-Dq0rMrCpRy5pRkjSmIIkN23WCAnQh9n/fD1m/xx36MY=";
 
   # Build without the self-updating feature
   buildNoDefaultFeatures = true;
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-vzhz+KeTtH+0x03+7jWUGRqTIiI6oLHMxdNodZRlS34=";
+    hash = "sha256-V6+5I3aFI3ZX9vwoIjmpIYoypm3345EaDBXhtDZkp18=";
   };
 
   preBuild = ''
