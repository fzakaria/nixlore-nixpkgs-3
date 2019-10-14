From: "Eric Culp" <eculperic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.setuptools: exclude windows files
Date: Mon, 14 Oct 2019 02:51:03 +0000
Message-ID: <71101.patch.38858b71ffbb@nixpkgs.nixlore.dev>
In-Reply-To: <71101@nixpkgs.nixlore.dev>
References: <71101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71101/commits/38858b71ffbb6a203586bef1bd2b149d90c8b6be
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are various *.exe and *.xml files used only on windows. setuptools
includes them by default since it normally creates a single release for
all operating systems.

This reduces the size from 1020.0K to 801.6K according to `nix-path -sh`.
---
 pkgs/development/python-modules/setuptools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 569ff017ea9b..7bbcb772322d 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -6,6 +6,7 @@
 , unzip
 , callPackage
 , bootstrapped-pip
+, lib
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,8 @@ buildPythonPackage rec {
       dst=$out/${python.sitePackages}
       mkdir -p $dst
       export PYTHONPATH="$dst:$PYTHONPATH"
+      ${lib.strings.optionalString (!stdenv.hostPlatform.isWindows)
+        "export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0"}
       ${python.pythonForBuild.interpreter} setup.py install --prefix=$out
       wrapPythonPrograms
   '';
