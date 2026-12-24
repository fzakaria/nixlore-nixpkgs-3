From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vodozemac-bindings-cpp: 0.2.1 -> 1.0.0
Date: Thu, 24 Dec 2026 08:19:38 +0000
Message-ID: <606814.patch.ccb6a60b4fd4@nixpkgs.nixlore.dev>
In-Reply-To: <606814@nixpkgs.nixlore.dev>
References: <606814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606814/commits/ccb6a60b4fd4077fa0c1416d68fa2703fee076e6
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
index 2162086118ae..2d3de8e15f13 100644
--- a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
+++ b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
@@ -9,17 +9,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vodozemac-bindings-cpp";
-  version = "0.2.1";
+  version = "1.0.0";
 
   src = fetchgit {
     url = "https://iron.lily-is.land/diffusion/VB/vodozemac-bindings.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j6s+O3s6xSIZ+6aWI3itVwL4OU4qhoXos1R2NMBrJdo=";
+    hash = "sha256-UZgao4FZ8CAKYwtS5bMRakj4HQTrTXLmpLDhqfM695I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-RyZGR6VxWH98ujydPFbuzKZil+1pxk4qD6EuaCnN1Y8=";
+    hash = "sha256-ljT/3OGmppX15OPpDhMlNNLJ9HkKyzY9Zmmd7qDC04E=";
   };
 
   makeFlags = [
