From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] astral, home-assistant, vincenty: Remove 'name'
Date: Tue, 09 Jan 2018 22:31:24 +0000
Message-ID: <33675.patch.5f70c81d485f@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675/commits/5f70c81d485f80331b8902533eebddf63a4b5aec
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage inherits from toPythonModule which automatically
generates the name for the package with
"name ? "${attrs.pname}-${attrs.version}" in the file mk-python-derivation.nix
---
 pkgs/development/python-modules/astral/default.nix   | 1 -
 pkgs/development/python-modules/vincenty/default.nix | 1 -
 pkgs/servers/home-assistant/default.nix              | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/astral/default.nix b/pkgs/development/python-modules/astral/default.nix
index 4b9aec5e9aae..76dba87f9648 100644
--- a/pkgs/development/python-modules/astral/default.nix
+++ b/pkgs/development/python-modules/astral/default.nix
@@ -3,7 +3,6 @@
 buildPythonPackage rec {
   pname = "astral";
   version = "1.4";
-  name  = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/vincenty/default.nix b/pkgs/development/python-modules/vincenty/default.nix
index f9ef4e303427..2f89313bcb0c 100644
--- a/pkgs/development/python-modules/vincenty/default.nix
+++ b/pkgs/development/python-modules/vincenty/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   version = "0.1.4";
   pname = "vincenty";
 
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7f11208f890a..c2ea5c282292 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchFromGitHub, fetchurl, python3Packages, git, nmap }:
 
 python3Packages.buildPythonApplication rec {
-  name = "${pname}-${version}";
   version = "0.60.1";
   pname = "homeassistant";
 
