From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! vdirsyncer: 0.16.3 -> 0.17.0a1
Date: Mon, 25 Dec 2017 14:23:02 +0000
Message-ID: <33052.patch.11ed20c81a1c@nixpkgs.nixlore.dev>
In-Reply-To: <33052@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052/commits/11ed20c81a1c44eefb5c2878f92c1365e44009b7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vdirsyncer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
index 39ee0bd5b8a9..d1a3a8beb37f 100644
--- a/pkgs/tools/misc/vdirsyncer/default.nix
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python3Packages, glibcLocales, pkgs }:
+{ stdenv, fetchurl, python3Packages, glibcLocales, pkgs, rust, cargo }:
 
 # Packaging documentation at:
 # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
@@ -22,8 +22,8 @@ pythonPackages.buildPythonApplication rec {
     atomicwrites
     milksnake
 
-    pkgs.cargo
-    pkgs.rustc
+    cargo
+    rustc
   ];
 
   buildInputs = with pythonPackages; [hypothesis pytest pytest-localserver pytest-subtesthack setuptools_scm ] ++ [ glibcLocales ];
