From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: 3.32.0 -> 4.5.0
Date: Fri, 30 Oct 2026 08:40:56 +0000
Message-ID: <580868.patch.a1c1ad8c1154@nixpkgs.nixlore.dev>
In-Reply-To: <580868@nixpkgs.nixlore.dev>
References: <580868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580868/commits/a1c1ad8c115430199397e6f0ee5861b84f9f132b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 4 ++--
 pkgs/by-name/ka/kata-runtime/package.nix     | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 70a02f5140ea..825d029984cc 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -10,11 +10,11 @@ let
   images = {
     x86_64-linux = {
       suffix = "amd64";
-      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      hash = "sha256-jnmvwtwxD61sE+X6qdiU/3BZsoJtERycjd5xdvJskWI=";
     };
     aarch64-linux = {
       suffix = "arm64";
-      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+      hash = "sha256-8ijOciBqQ8//n/wX2WlffJMCSZ2LqMs9rIAnsrt4f9M=";
     };
   };
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 144fbc2cac55..4f207b61608b 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "3.32.0";
+  version = "4.5.0";
 
   kata-images-all = callPackage ./kata-images.nix { inherit version; };
 
@@ -39,12 +39,12 @@ buildGoModule rec {
     owner = "kata-containers";
     repo = "kata-containers";
     rev = version;
-    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
+    hash = "sha256-l/CPjZ5MoHQApnSienBuGBC5rXcTZsa5RQNUZ9Xacp0=";
   };
 
   sourceRoot = "${src.name}/src/runtime";
 
-  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
+  vendorHash = "sha256-irIviAjisJO3Aua8Ga2BzJXQq+c1CgbsCNj8yIkCSu8=";
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
