From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] darwin.binutils: set low priority
Date: Thu, 09 May 2019 07:38:46 +0000
Message-ID: <61180.patch.2816d99e70cb@nixpkgs.nixlore.dev>
In-Reply-To: <61180@nixpkgs.nixlore.dev>
References: <61180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61180/commits/2816d99e70cb603a0a28566c3967608599908e9a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4fbfe4217bfbe3b8ed1ddad606e9e559ae3d2e9)
---
 pkgs/os-specific/darwin/binutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
index 5ba4371c3bba..3b5e8f1207a2 100644
--- a/pkgs/os-specific/darwin/binutils/default.nix
+++ b/pkgs/os-specific/darwin/binutils/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation {
 
   meta = {
     maintainers = with stdenv.lib.maintainers; [ matthewbauer ];
+    priority = 10;
   };
 }
