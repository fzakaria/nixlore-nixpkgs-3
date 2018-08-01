From: "snaar" <snaar@snaar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lesspipe: add dependency on ncurses; actually pull in deps and put them on path
Date: Wed, 01 Aug 2018 04:14:58 +0000
Message-ID: <44287.patch.ad8c405931c3@nixpkgs.nixlore.dev>
In-Reply-To: <44287@nixpkgs.nixlore.dev>
References: <44287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44287/commits/ad8c405931c3354388700f5665bd39565033287f
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6bc77d30e39cc345f36d0c33979819dcb305d2a)
---
 pkgs/tools/misc/lesspipe/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 25c5e826648f..b3433be58292 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -1,11 +1,12 @@
-{ stdenv, fetchFromGitHub, perl, file }:
+{ stdenv, lib, fetchFromGitHub, makeWrapper, perl, file, ncurses }:
 
 stdenv.mkDerivation rec {
   name = "lesspipe-${version}";
   version = "1.82";
 
-  buildInputs = [ perl ];
+  buildInputs = [ makeWrapper perl ];
   preConfigure = "patchShebangs .";
+  preFixupPhases = ["wrapWithDepsPhase"];
 
   src = fetchFromGitHub {
     owner = "wofr06";
@@ -14,6 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "0vb7bpap8vy003ha10hc7hxl17y47sgdnrjpihgqxkn8k0bfqbbq";
   };
 
+  wrapWithDepsPhase = ''
+    wrapProgram $out/bin/lesspipe.sh --prefix PATH ":" ${lib.makeBinPath [ file ncurses ]}
+  '';
+
   meta = with stdenv.lib; {
     description = "A preprocessor for less";
     longDescription = ''
