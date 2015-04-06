From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Stella: 4.2 -> 4.6
Date: Mon, 06 Apr 2015 01:42:22 +0000
Message-ID: <7199.patch.a6d3f0f9356c@nixpkgs.nixlore.dev>
In-Reply-To: <7199@nixpkgs.nixlore.dev>
References: <7199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7199/commits/a6d3f0f9356c329b5c0bb107e72689dd4616fd81
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/stella/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
index 198226c759a5..a2338f376a74 100644
--- a/pkgs/misc/emulators/stella/default.nix
+++ b/pkgs/misc/emulators/stella/default.nix
@@ -1,19 +1,20 @@
 { stdenv, fetchurl, pkgconfig, SDL2 }:
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
 
   name = "stella-${version}";
-  version = "4.2";
+  version = "4.6";
 
   src = fetchurl {
     url = "http://downloads.sourceforge.net/project/stella/stella/${version}/${name}-src.tar.gz";
-    sha256 = "0aikd7l5ill0vl5q06dg1wly8v9vav7wd78yjm6rmikd0cd2irzh";
+    sha256 = "03vg8cxr0hn99vrr2dcwhv610xi9vhlw08ypazpm0nny522a9j4d";
   };
 
   buildInputs = with stdenv.lib;
   [ pkgconfig SDL2 ];
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "An open-source Atari 2600 VCS emulator";
     longDescription = ''
     Stella is a multi-platform Atari 2600 VCS emulator released under
