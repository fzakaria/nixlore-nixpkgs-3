From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Integrate peterhoeg's suggestions
Date: Wed, 11 Oct 2017 22:14:57 +0000
Message-ID: <30330.patch.27189d453e31@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/27189d453e31633b0a3a471760d92762ec2a3553
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/home-manager/default.nix     | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index f3cda2bee35e..443acf96e3ea 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -1,7 +1,7 @@
 #Taken directly from
 #https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
 
-{ pkgs,bash,coreutils,less,stdenv,makeWrapper,fetchFromGitHub
+{ bash, coreutils, less, stdenv, makeWrapper, fetchFromGitHub
 
   # Extra path to the Home Manager modules. If set then this path will
   # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
@@ -9,17 +9,17 @@
 , modulesPath ? null
 }:
 
-stdenv.mkDerivation rec{
+stdenv.mkDerivation rec {
   name = "home-manager-${version}";
   version = "2017-10-11";
-  src=fetchFromGitHub{
+  src = fetchFromGitHub{
     owner = "rycee";
     repo = "home-manager";
     rev = "7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
     sha256 = "04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
   };
-  buildInputs=[makeWrapper];
-  phases = [ "installPhase" ];
+  nativeBuildInputs = [ makeWrapper ];
+  dontBuild = true;
 
   installPhase = let
     dot = "${src}/home-manager/home-manager" ;
@@ -39,7 +39,8 @@ stdenv.mkDerivation rec{
 
   meta = with stdenv.lib; {
     description = "A user environment configurator";
-    maintainers = [ maintainers.rycee ];
+    maintainers = with mantainers; [ rycee ];
     platforms = platforms.linux;
+    license = license.mit;
   };
 }
