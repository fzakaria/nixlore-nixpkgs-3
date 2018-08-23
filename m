From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilv 0.24.0 -> 0.24.4
Date: Thu, 23 Aug 2018 22:50:54 +0000
Message-ID: <45523.patch.16054631b88d@nixpkgs.nixlore.dev>
In-Reply-To: <45523@nixpkgs.nixlore.dev>
References: <45523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45523/commits/16054631b88d4e95044bef11949dc3e4c76838e5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lilv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
index f28e374c852a..7d28685c9e25 100644
--- a/pkgs/development/libraries/audio/lilv/default.nix
+++ b/pkgs/development/libraries/audio/lilv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lv2, pkgconfig, python, serd, sord, sratom }:
+{ stdenv, fetchurl, lv2, pkgconfig, python, serd, sord, sratom, libsndfile }:
 
 stdenv.mkDerivation rec {
   name = "lilv-${version}";
@@ -10,9 +10,9 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ lv2 python serd sord sratom ];
+  buildInputs = [ lv2 python serd sord sratom libsndfile ];
 
-  configurePhase = "${python.interpreter} waf configure --prefix=$out";
+  configurePhase = "${python.interpreter} waf configure --prefix=$out --default-lv2-path=~/.lv2:~/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2";
 
   buildPhase = "${python.interpreter} waf";
 
