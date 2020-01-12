From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blivet: add missing selinux module
Date: Sun, 12 Jan 2020 18:43:43 +0000
Message-ID: <77572.patch.4f5166b8fb48@nixpkgs.nixlore.dev>
In-Reply-To: <77572@nixpkgs.nixlore.dev>
References: <77572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77572/commits/4f5166b8fb48340cc0f6a96eb62fba78f4942005
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blivet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 9bf93fe8c380..6f4983e9c888 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, buildPythonPackage, pykickstart, pyparted, pyblock
-, pyudev, six, libselinux, cryptsetup, multipath-tools, lsof, utillinux
+, pyudev, six, libselinux, cryptsetup, multipath-tools, lsof, utillinux, libselinux
 }:
 
 let
@@ -31,7 +31,7 @@ in buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pykickstart pyparted pyblock pyudev libselinux cryptsetupWithPython
-    six
+    six libselinux
   ];
 
   # Tests are in nixos/tests/blivet.nix.
