From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vdirsyncer: Move disabled logic into expression
Date: Fri, 15 May 2020 06:10:28 +0000
Message-ID: <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
In-Reply-To: <87865@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865/commits/14f015a15cef6a5cbe7c5b568073a6fafc9eaedc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 2 ++
 pkgs/development/python-modules/vdirsyncer/stable.nix  | 2 ++
 pkgs/top-level/python-packages.nix                     | 6 +++---
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 6863e31ef0e9..1a5494634bb0 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, isPy27
 , fetchpatch
 , rustPlatform
 , pkg-config
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   version = "unstable-2018-08-05";
   pname = "vdirsyncer";
   name = "${pname}-${version}";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "spk";
diff --git a/pkgs/development/python-modules/vdirsyncer/stable.nix b/pkgs/development/python-modules/vdirsyncer/stable.nix
index bd5f827e7a72..cb90bfbc5988 100644
--- a/pkgs/development/python-modules/vdirsyncer/stable.nix
+++ b/pkgs/development/python-modules/vdirsyncer/stable.nix
@@ -2,6 +2,7 @@
 , pythonAtLeast
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , fetchpatch
 , click
 , click-log
@@ -24,6 +25,7 @@
 buildPythonPackage rec {
   version = "0.16.7";
   pname = "vdirsyncer";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e825b75e1082..c7c14cc95cf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1607,12 +1607,12 @@ in {
 
   vdf = callPackage ../development/python-modules/vdf { };
 
-  vdirsyncer = disabledIf (!isPy3k) (callPackage ../development/python-modules/vdirsyncer {
+  vdirsyncer = callPackage ../development/python-modules/vdirsyncer {
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Security;
     inherit (pkgs) pkg-config openssl rustPlatform;
-  });
+  };
 
-  vdirsyncerStable = disabledIf (!isPy3k) (callPackage ../development/python-modules/vdirsyncer/stable.nix { });
+  vdirsyncerStable = callPackage ../development/python-modules/vdirsyncer/stable.nix { };
 
   vidstab = callPackage ../development/python-modules/vidstab { };
 
