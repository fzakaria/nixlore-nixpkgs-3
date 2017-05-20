From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] c14: switch back to fetchFromGitHub
Date: Sat, 20 May 2017 21:23:14 +0000
Message-ID: <25948.patch.52b41c5a30cb@nixpkgs.nixlore.dev>
In-Reply-To: <25948@nixpkgs.nixlore.dev>
References: <25948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25948/commits/52b41c5a30cb518b19f767172357b821887a3427
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index 08bbd0069a8f..e7aa7bb67280 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "c14-cli-unstable-${version}";
@@ -7,9 +7,10 @@ buildGoPackage rec {
 
   goPackagePath = "github.com/online-net/c14-cli";
 
-  src = fetchgit {
+  src = fetchFromGitHub {
+    owner = "online-net";
+    repo = "c14-cli";
     inherit rev;
-    url = "https://github.com/online-net/c14-cli";
     sha256 = "1b44bh0zhh6rhw4d3nprnnxhjgaskl9kzp2cvwwyli5svhjxrfdj";
   };
 
