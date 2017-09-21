From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] topydo: really move out of python-packages
Date: Thu, 21 Sep 2017 21:17:26 +0000
Message-ID: <29649.patch.446f9c96f548@nixpkgs.nixlore.dev>
In-Reply-To: <29649@nixpkgs.nixlore.dev>
References: <29649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29649/commits/446f9c96f548cab37984aa6cd510ae7e16c3791d
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/topydo/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix           | 2 +-
 pkgs/top-level/python-packages.nix        | 2 +-
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/topydo/default.nix b/pkgs/applications/misc/topydo/default.nix
index f115c7b22f01..34952b9c0f4d 100644
--- a/pkgs/applications/misc/topydo/default.nix
+++ b/pkgs/applications/misc/topydo/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, arrow, icalendar, mock, freezegun
-, coverage, glibcLocales, isPy3k, green, pylint, prompt_toolkit, urwid, watchdog }:
+{ stdenv, python3Packages, fetchFromGitHub, glibcLocales }:
 
-buildPythonPackage rec {
+with python3Packages;
+
+buildPythonApplication rec {
   pname = "topydo";
   version = "0.13";
   name  = "${pname}-${version}";
-  disabled = (!isPy3k);
 
   src = fetchFromGitHub {
     owner = "bram85";
@@ -22,6 +22,7 @@ buildPythonPackage rec {
     urwid
     watchdog
   ];
+
   checkInputs = [ mock freezegun coverage green pylint ];
 
   LC_ALL="en_US.UTF-8";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e326c8be1a1..2a4f43a4353b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16522,7 +16522,7 @@ with pkgs;
     quazip = quazip_qt4;
   };
 
-  topydo = (newScope python3Packages) ../applications/misc/topydo {};
+  topydo = callPackage ../applications/misc/topydo {};
 
   torchPackages = recurseIntoAttrs ( callPackage ../applications/science/machine-learning/torch {
     lua = luajit ;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13df3a6fc0ba..aa432650c3d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25804,7 +25804,7 @@ EOF
     };
   };
 
-  topydo = callPackage ../development/python-modules/topydo {};
+  topydo = builtins.trace "python3Packages.topydo was moved to topydo" pkgs.topydo; # 2017-09-22
 
   w3lib = buildPythonPackage rec {
     name = "w3lib-${version}";
