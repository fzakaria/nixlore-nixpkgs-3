From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] circleci-cli: 0.1.2569 -> 0.1.5245
Date: Thu, 01 Nov 2018 15:48:21 +0000
Message-ID: <49595.patch.6688d28e4130@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595/commits/6688d28e41305fd46ee337ad19a2d854fa094490
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update to use implicit goPackagePath and pname-version
---
 pkgs/development/tools/misc/circleci-cli/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/circleci-cli/default.nix b/pkgs/development/tools/misc/circleci-cli/default.nix
index 97cf820f9a94..3b5a40cc072f 100644
--- a/pkgs/development/tools/misc/circleci-cli/default.nix
+++ b/pkgs/development/tools/misc/circleci-cli/default.nix
@@ -2,12 +2,10 @@
 
 let
   owner = "CircleCI-Public";
-  pname = "circleci-cli";
-  version = "0.1.2569";
 in
 buildGoPackage rec {
-  name = "${pname}-${version}";
-  inherit version;
+  pname = "circleci-cli";
+  version = "0.1.5245";
 
   src =  fetchFromGitHub {
     inherit owner;
@@ -16,8 +14,6 @@ buildGoPackage rec {
     sha256 = "0ixiqx8rmia02r44zbhw149p5x9r9cv1fsnlhl8p2x5zd2bdr18x";
   };
 
-  goPackagePath = "github.com/${owner}/${pname}";
-
   meta = with stdenv.lib; {
     # Box blurb edited from the AUR package circleci-cli
     description = ''
