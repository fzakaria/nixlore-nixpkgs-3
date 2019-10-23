From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] pythonPackages.astor: disable for python2
Date: Wed, 23 Oct 2019 07:41:16 +0000
Message-ID: <71780.patch.ded0a4b6c02b@nixpkgs.nixlore.dev>
In-Reply-To: <71780@nixpkgs.nixlore.dev>
References: <71780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71780/commits/ded0a4b6c02b56f66099d6016dc1895e4e111a6d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  The setup.py is no longer valid with setuptools>=41.4.0
---
 pkgs/development/python-modules/astor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/astor/default.nix b/pkgs/development/python-modules/astor/default.nix
index 903b892f3222..ecbbaa3824f8 100644
--- a/pkgs/development/python-modules/astor/default.nix
+++ b/pkgs/development/python-modules/astor/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy27, pytest }:
 
 buildPythonPackage rec {
   pname = "astor";
   version = "0.8.0";
+  disabled = isPy27; # setup.py is no longer valid with setuptools>=41.4
 
   src = fetchPypi {
     inherit pname version;
