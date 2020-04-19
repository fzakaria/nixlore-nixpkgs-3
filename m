From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[WIP] {help wanted} twolame: 2017-09-27 -> 0.4.0"
Date: Sun, 19 Apr 2020 00:43:46 +0000
Message-ID: <85527.patch.0bab5253b179@nixpkgs.nixlore.dev>
In-Reply-To: <85527@nixpkgs.nixlore.dev>
References: <85527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85527/commits/0bab5253b179ebe324204d73c18db1e4c1a787f1
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/twolame/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/twolame/default.nix b/pkgs/development/libraries/twolame/default.nix
index db1741196cce..7c44731ef130 100644
--- a/pkgs/development/libraries/twolame/default.nix
+++ b/pkgs/development/libraries/twolame/default.nix
@@ -1,27 +1,25 @@
 { stdenv, fetchFromGitHub
-, autoreconfHook
-, pkgconfig
-, libsndfile, xmlto, asciidoc }:
+, autoreconfHook, pkgconfig
+, libsndfile }:
 
-with stdenv.lib;
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
 
   pname = "twolame";
-  version = "0.4.0";
+  version = "2017-09-27";
 
   src = fetchFromGitHub {
     owner = "njh";
     repo = "twolame";
-    rev = version;
-    sha256 = "0ckwdx5kmgmh1jq2wl6c9d57pf6z6p2wjdy6fw01a8f3clg21a8g";
+    rev = "977c8ac55d8ca6d5f35d1d413a119dac2b3b0333";
+    sha256 = "1rq3yc8ygzdqid9zk6pixmm4w9sk2vrlx217lhn5bjaglv7iyf7x";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig xmlto asciidoc ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ libsndfile ];
 
   doCheck = false; # fails with "../build-scripts/test-driver: line 107: -Mstrict: command not found"
 
-  meta = {
+  meta = with stdenv.lib;{
     description = "A MP2 encoder";
     longDescription = ''
       TwoLAME is an optimised MPEG Audio Layer 2 (MP2) encoder based on
