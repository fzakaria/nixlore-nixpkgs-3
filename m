From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python.pkgs.msrest: cleanup
Date: Thu, 28 Mar 2019 18:00:20 +0000
Message-ID: <58498.patch.fe76cf8e60c4@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/fe76cf8e60c40a3f5ccc0a396d1b49ab5b91bf22
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally pushed fcf74c6 in a premature state.

(cherry picked from commit 0cbe2fa18cd5c3d788b7045a76984241227f20d0)
---
 .../development/python-modules/msrest/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
index 7e40f555cd74..bb7f8a9c62dd 100644
--- a/pkgs/development/python-modules/msrest/default.nix
+++ b/pkgs/development/python-modules/msrest/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pythonAtLeast
 , requests
 , requests_oauthlib
 , isodate
@@ -9,17 +10,15 @@
 , aiodns
 , pytest
 , httpretty
+, trio
 }:
 
 buildPythonPackage rec {
   version = "0.6.4";
   pname = "msrest";
 
-  #src = fetchPypi {
-  #  inherit pname version;
-  #  sha256 = "5dadd54bec98d52cd9f43fb095015c346135b8cafaa35f24c7309cc25d3ad266";
-  #};
-
+  # no tests in PyPI tarball
+  # see https://github.com/Azure/msrest-for-python/pull/152
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "msrest-for-python";
@@ -33,10 +32,12 @@ buildPythonPackage rec {
     aiohttp aiodns
   ];
 
-  checkInputs = [ pytest httpretty ];
+  checkInputs = [ pytest httpretty ]
+    ++ lib.optional (pythonAtLeast "3.5") trio;
 
+  # Deselected tests require network access
   checkPhase = ''
-    pytest tests/
+    pytest tests/ -k "not test_conf_async_trio_requests"
   '';
 
   meta = with lib; {
