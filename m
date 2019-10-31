From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/development/compilers/sapmachine/default.nix
Date: Thu, 31 Oct 2019 20:29:30 +0000
Message-ID: <72385.patch.15ee5ba6728f@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/15ee5ba6728f108124364cad903a82464311b43f
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/development/compilers/sapmachine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index 18091d1b4fab..83a0f91fae82 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -10,7 +10,7 @@ let
   sha256 = if stdenv.isDarwin then sha256_darwin else sha256_linux;
   homepath = if stdenv.isDarwin then "Contents/Home" else ".";
 
-jdk = stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   inherit version platform sha256 homepath;
 
   name = "sapmachine";
