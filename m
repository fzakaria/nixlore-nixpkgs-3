From: "David Virgilio" <drvirgilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frescobaldi: add pygame dependency for midi support
Date: Fri, 23 Jan 2015 05:35:52 +0000
Message-ID: <5909.patch.0075e6bd3a96@nixpkgs.nixlore.dev>
In-Reply-To: <5909@nixpkgs.nixlore.dev>
References: <5909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5909/commits/0075e6bd3a969762725d452dbb28c2b8feaa09fd
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/frescobaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/frescobaldi/default.nix b/pkgs/misc/frescobaldi/default.nix
index 36b6b770bdad..0ccc0c7c6cfe 100644
--- a/pkgs/misc/frescobaldi/default.nix
+++ b/pkgs/misc/frescobaldi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, lilypond, pyqt4 }:
+{ stdenv, fetchurl, pythonPackages, lilypond, pyqt4, pygame }:
 
 pythonPackages.buildPythonPackage rec {
   name = "frescobaldi-${version}";
@@ -11,7 +11,7 @@ pythonPackages.buildPythonPackage rec {
   };
 
   propagatedBuildInputs = with pythonPackages; [ lilypond
-    pyqt4 poppler-qt4 ];
+    pyqt4 poppler-qt4 pygame ];
 
   patches = [ ./setup.cfg.patch ./python-path.patch ];
 
