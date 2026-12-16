From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: 0.11.0 -> 0.12.1
Date: Wed, 16 Dec 2026 09:03:31 +0000
Message-ID: <603114.patch.ebb6cc8314af@nixpkgs.nixlore.dev>
In-Reply-To: <603114@nixpkgs.nixlore.dev>
References: <603114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603114/commits/ebb6cc8314afc5a77d646e1465ad2c832215f8bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 87fea32b588c..cbbd05f63bc5 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -14,18 +14,18 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "0.11.0";
+  version = "0.12.1";
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "fff";
     tag = "v${version}";
-    hash = "sha256-GSjvvdLkuezFUrHqiSeePa64VRb3tabOKZNqEE5XSAw=";
+    hash = "sha256-6vaemVzF/7T2O5q2aZxHT7g9TgHNZdX2vqumYr36/DI=";
   };
   fff-nvim-lib = rustPlatform.buildRustPackage {
     pname = "fff-nvim-lib";
     inherit version src;
 
-    cargoHash = "sha256-VKI7MnqCGis78qmYuBkViT96ZhG4Wy9vARdnmGV048A=";
+    cargoHash = "sha256-aqQ9sTf9loxI8vHNFDUv0um2GzYYcv7qP/cKOV7t53A=";
 
     cargoBuildFlags = [
       "-p"
