From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] darwin.binutils: set low priority
Date: Mon, 03 Jun 2019 23:29:41 +0000
Message-ID: <62640.patch.ab28cfaac703@nixpkgs.nixlore.dev>
In-Reply-To: <62640@nixpkgs.nixlore.dev>
References: <62640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62640/commits/ab28cfaac70395ac2633efaa529244e10f4072b8
X-GitHub-Login: kfiz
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
