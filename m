From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vdirsyncer: use buildPythonPackage as it's a package now
Date: Sat, 25 Apr 2020 10:39:20 +0000
Message-ID: <85993.patch.97a72e5f298e@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993/commits/97a72e5f298ea62cc5c0eaa9db477b57456062bd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vdirsyncer/default.nix | 4 ++--
 pkgs/tools/misc/vdirsyncer/stable.nix  | 4 ++--
 pkgs/top-level/python-packages.nix     | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
index 7ce5064fbce4..6863e31ef0e9 100644
--- a/pkgs/tools/misc/vdirsyncer/default.nix
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, buildPythonApplication
+, buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
 , rustPlatform
@@ -25,7 +25,7 @@
 
 # Packaging documentation at:
 # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
-buildPythonApplication rec {
+buildPythonPackage rec {
   version = "unstable-2018-08-05";
   pname = "vdirsyncer";
   name = "${pname}-${version}";
diff --git a/pkgs/tools/misc/vdirsyncer/stable.nix b/pkgs/tools/misc/vdirsyncer/stable.nix
index 56a4dd9590c7..bd5f827e7a72 100644
--- a/pkgs/tools/misc/vdirsyncer/stable.nix
+++ b/pkgs/tools/misc/vdirsyncer/stable.nix
@@ -1,6 +1,6 @@
 { stdenv
 , pythonAtLeast
-, buildPythonApplication
+, buildPythonPackage
 , fetchPypi
 , fetchpatch
 , click
@@ -21,7 +21,7 @@
 
 # Packaging documentation at:
 # https://github.com/pimutils/vdirsyncer/blob/0.16.7/docs/packaging.rst
-buildPythonApplication rec {
+buildPythonPackage rec {
   version = "0.16.7";
   pname = "vdirsyncer";
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e10104de6cea..9e05c33caaee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1607,12 +1607,12 @@ in {
 
   vdf = callPackage ../development/python-modules/vdf { };
 
-  vdirsyncer = disabledIf (!isPy3k) callPackage ../tools/misc/vdirsyncer {
+  vdirsyncer = disabledIf (!isPy3k) (callPackage ../tools/misc/vdirsyncer {
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Security;
     inherit (pkgs) pkg-config openssl rustPlatform;
-  };
+  });
 
-  vdirsyncerStable = disabledIf (!isPy3k) callPackage ../tools/misc/vdirsyncer/stable.nix { };
+  vdirsyncerStable = disabledIf (!isPy3k) (callPackage ../tools/misc/vdirsyncer/stable.nix { });
 
   vidstab = callPackage ../development/python-modules/vidstab { };
 
