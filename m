From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] circleci-cli: removed unneeded dependencies
Date: Thu, 20 Sep 2018 13:57:38 +0000
Message-ID: <46983.patch.2253adabc9ab@nixpkgs.nixlore.dev>
In-Reply-To: <46983@nixpkgs.nixlore.dev>
References: <46983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46983/commits/2253adabc9abf00f94a44196dccd83e8e78b010d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/circleci-cli/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/circleci-cli/default.nix b/pkgs/development/tools/misc/circleci-cli/default.nix
index eeb3641e737d..cc062eca932e 100644
--- a/pkgs/development/tools/misc/circleci-cli/default.nix
+++ b/pkgs/development/tools/misc/circleci-cli/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, docker, makeWrapper, buildGoPackage }:
+{ stdenv, fetchFromGitHub, buildGoPackage }:
 
 let
   owner = "CircleCI-Public";
@@ -18,8 +18,6 @@ buildGoPackage rec {
 
   goPackagePath = "github.com/${owner}/${pname}";
 
-  nativeBuildInputs = [ makeWrapper ];
-
   meta = with stdenv.lib; {
     # Box blurb edited from the AUR package circleci-cli
     description = ''
