From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroku: 3.42.20 -> 3.43.2
Date: Mon, 23 May 2016 22:25:11 +0000
Message-ID: <15657.patch.1b682f83f960@nixpkgs.nixlore.dev>
In-Reply-To: <15657@nixpkgs.nixlore.dev>
References: <15657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15657/commits/1b682f83f96014aa25fd5698498bec0ecfc3d955
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/heroku/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
index d3e115708cc2..1a23f1ba2331 100644
--- a/pkgs/development/tools/heroku/default.nix
+++ b/pkgs/development/tools/heroku/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchurl, postgresql, ruby, makeWrapper, nodejs-5_x }:
+{ stdenv, fetchurl, postgresql, ruby, makeWrapper, nodejs-6_x }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  version = "3.42.20";
+  version = "3.43.2";
   name = "heroku-${version}";
 
   meta = {
@@ -14,13 +14,13 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/assets.heroku.com/heroku-client/heroku-client-${version}.tgz";
-    sha256 = "1d472vm37lx5nyyaymjglavisb1mkyzbjglzjp5im7wjfifvsd29";
+    sha256 = "1sapbxg7pzi89c95k0vsp8k5bysggkjf58jwck2xs0y4ly36wbnc";
   };
 
   installPhase = ''
     mkdir -p $out
     cp -R * $out/
-    wrapProgram $out/bin/heroku --set HEROKU_NODE_PATH ${nodejs-5_x}/bin/node
+    wrapProgram $out/bin/heroku --set HEROKU_NODE_PATH ${nodejs-6_x}/bin/node
   '';
 
   buildInputs = [ ruby postgresql makeWrapper ];
