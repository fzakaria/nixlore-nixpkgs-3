From: "Wayne Warren" <wayne.warren.s@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Address PR feedback.
Date: Sun, 08 Jul 2018 16:46:33 +0000
Message-ID: <43227.patch.656740da3b10@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227/commits/656740da3b10f0a04b314fd8e33e2ef0a8b82a61
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The 'go' input parameter is apparently unnecessary.
* The 'enableParallelBuilding' setting is apparently true by default.
---
 pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
index 8b01cde859c9..dc4e4b93b1dd 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, go }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "dnscrypt-proxy2-${version}";
@@ -13,8 +13,6 @@ buildGoPackage rec {
     sha256 = "0iwvndk1h550zmwhwablb0smv9n2l51hqbmzj354mcgi6frnx819";
   };
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "A tool that provides secure DNS resolution.";
 
