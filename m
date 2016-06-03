From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] simavr: build on Darwin
Date: Fri, 03 Jun 2016 17:50:42 +0000
Message-ID: <15961.patch.a048d18d4f17@nixpkgs.nixlore.dev>
In-Reply-To: <15961@nixpkgs.nixlore.dev>
References: <15961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15961/commits/a048d18d4f17a96a8954acd480ab6cf61a32a4c5
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 7 ++++---
 pkgs/top-level/all-packages.nix           | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index 33540e058d94..8129092e1d92 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, avrgcclibc, libelf, which, git, pkgconfig, freeglut
-, mesa }:
+, mesa, OpenGL, GLUT }:
 
 stdenv.mkDerivation rec {
   name = "simavr-${version}";
@@ -16,12 +16,13 @@ stdenv.mkDerivation rec {
   buildFlags = "AVR_ROOT=${avrgcclibc}/avr SIMAVR_VERSION=${version}";
   installFlags = buildFlags + " DESTDIR=$(out)";
 
-  postFixup = ''
+  postFixup = stdenv.lib.optional (!stdenv.isDarwin) ''
     target="$out/bin/simavr"
     patchelf --set-rpath "$(patchelf --print-rpath "$target"):$out/lib" "$target"
   '';
 
-  buildInputs = [ which git avrgcclibc libelf pkgconfig freeglut mesa ];
+  buildInputs = [ which git avrgcclibc libelf pkgconfig mesa OpenGL ]
+    ++ (if stdenv.isDarwin then [ GLUT ] else [ freeglut ]);
 
   meta = with stdenv.lib; {
     description = "A lean and mean Atmel AVR simulator for Linux";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a66caca90aa..c32968c8fba4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9014,7 +9014,9 @@ in
   silgraphite = callPackage ../development/libraries/silgraphite {};
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix {};
 
-  simavr = callPackage ../development/tools/simavr { };
+  simavr = callPackage ../development/tools/simavr {
+    inherit (darwin.apple_sdk.frameworks) OpenGL GLUT;
+  };
 
   simgear = callPackage ../development/libraries/simgear { };
 
