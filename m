From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] pythonPackages.devpi-common: fix meta evaluation
Date: Wed, 11 Oct 2017 09:56:23 +0000
Message-ID: <30310.patch.5ec0d69c360f@nixpkgs.nixlore.dev>
In-Reply-To: <30310@nixpkgs.nixlore.dev>
References: <30310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30310/commits/5ec0d69c360f6c48f15dfebb0783e280df7532be
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball job now seems OK again :-)
---
 pkgs/development/python-modules/devpi-common/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index ad5f8fef8855..971d53e3dddd 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -1,4 +1,4 @@
-{ pythonPackages }:
+{ stdenv, pythonPackages }:
 
 with pythonPackages;buildPythonPackage rec {
   pname = "devpi-common";
@@ -17,7 +17,7 @@ with pythonPackages;buildPythonPackage rec {
     py.test
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/devpi/devpi;
     description = "Utilities jointly used by devpi-server and devpi-client";
     license = licenses.mit;
