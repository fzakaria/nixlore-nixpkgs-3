From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Update 11.nix
Date: Thu, 31 Oct 2019 20:29:33 +0000
Message-ID: <72385.patch.457a5f57f845@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/457a5f57f845f98c93f6408375de9ae76e10d083
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on suggestions by Lassulus for default.nix file
---
 pkgs/development/compilers/sapmachine/11.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/sapmachine/11.nix b/pkgs/development/compilers/sapmachine/11.nix
index 12bd7db8c9da..e04c69f7827b 100644
--- a/pkgs/development/compilers/sapmachine/11.nix
+++ b/pkgs/development/compilers/sapmachine/11.nix
@@ -10,7 +10,7 @@ let
   sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
   homepath = if stdenv.isDarwin then "Contents/Home" else ".";
 
-jdk = stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   inherit version platform sha256 homepath;
 
   name = "sapmachine";
@@ -51,5 +51,4 @@ jdk = stdenv.mkDerivation rec {
     maintainers = with maintainers; [ choas ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
-};
-in jdk
+}
