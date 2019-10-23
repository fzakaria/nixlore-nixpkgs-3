From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] pythonPackages.twisted: disable python2
Date: Wed, 23 Oct 2019 07:41:01 +0000
Message-ID: <71780.patch.a1a8c96d8f0d@nixpkgs.nixlore.dev>
In-Reply-To: <71780@nixpkgs.nixlore.dev>
References: <71780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71780/commits/a1a8c96d8f0d05cb6824a34e2b42c254a825c930
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ruamel* dependencies no longer have correct namespacing for python2
---
 pkgs/development/python-modules/twisted/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 1a78e3afd0d5..1c91dfc2b48f 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , python
+, isPy27
 , zope_interface
 , incremental
 , automat
@@ -17,6 +18,7 @@
 buildPythonPackage rec {
   pname = "Twisted";
   version = "19.7.0";
+  disabled = isPy27; # ruamel namespace now conflicts in python27
 
   src = fetchPypi {
     inherit pname version;
