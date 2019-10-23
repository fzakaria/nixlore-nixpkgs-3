From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.twisted: disable for python2
Date: Wed, 23 Oct 2019 02:25:37 +0000
Message-ID: <71741.patch.18fa98af8afb@nixpkgs.nixlore.dev>
In-Reply-To: <71741@nixpkgs.nixlore.dev>
References: <71741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71741/commits/18fa98af8afbe80e2f381b3e3b27a344f8c19f67
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zone_interface is now a namespace package and python2
can't load an environemtn without collisions
---
 pkgs/development/python-modules/twisted/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 249ddb4be863..a23b143701db 100644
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
@@ -14,9 +15,11 @@
 , setuptools
 , idna
 }:
+
 buildPythonPackage rec {
   pname = "Twisted";
   version = "18.9.0";
+  disabled = isPy27; # zope_interface namespace collision
 
   src = fetchPypi {
     inherit pname version;
