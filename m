From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sclack: fix some changes introduced by slackclient 2.0
Date: Thu, 07 Nov 2019 19:22:59 +0000
Message-ID: <72994.patch.c7578de0a503@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994/commits/c7578de0a5035d850ff30e61a7e3d641c4b5c121
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pythonPackages.urwid_readline: 0.10 -> 0.11
pythonPackages.urwid: fix build/tests
---
 .../python-modules/sclack/default.nix         | 43 ++++++++++++++++---
 .../python-modules/urwid/default.nix          |  6 ++-
 .../python-modules/urwid_readline/default.nix | 11 +++--
 3 files changed, 48 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sclack/default.nix b/pkgs/development/python-modules/sclack/default.nix
index f12718f5365b..fd0bdf30b701 100644
--- a/pkgs/development/python-modules/sclack/default.nix
+++ b/pkgs/development/python-modules/sclack/default.nix
@@ -5,11 +5,15 @@
 , buildPythonPackage
 , writeTextFile
 , libcaca
+, glibcLocales
+, pytestCheckHook
 }:
 buildPythonPackage rec {
   pname = "sclack";
   version = "unstable-2019-07-15";
-  disabled = pythonOlder "3.4";
+
+  # slackclient 2.0 requires python 3.6 or higher -- https://github.com/slackapi/python-slackclient/wiki/Migrating-to-2.x#minimum-python-versions
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "haskellcamargo";
@@ -27,14 +31,41 @@ buildPythonPackage rec {
     urwid_readline
   ];
 
-  patchPhase = ''
-    substituteInPlace app.py --replace "'./config.json'" "'$out/bin/config.json'"
-    substituteInPlace setup.py --replace  "'asyncio'," ' '
+  LC_ALL = "en_US.UTF-8";
+  checkInputs = [ glibcLocales pytestCheckHook ];
+
+  # disable tests that prompt for user input and require network access
+  disabledTests = [
+    "test_workspace_token"
+    "test_auth"
+    "test_get_channels"
+    "test_get_members"
+    "test_get_members_pagination_1"
+    "test_get_members_pagination_2"
+  ];
+
+  prePatch = ''
+    # remove the dependency on asyncio from setup.py
+    # asyncio is included with python3.7+
+    substituteInPlace setup.py \
+      --replace  "'asyncio'," ' '
+
+    # slackclient renamed several major components in 2.x
+    # see the Migration Guide for more information -- https://github.com/slackapi/python-slackclient/wiki/Migrating-to-2.x#import-changes
+    for file in {sclack/store,tests/test_api}.py; do
+      substituteInPlace $file \
+      --replace 'slackclient' 'slack' \
+      --replace 'SlackClient' 'WebClient'
+    done
   '';
 
   postInstall = ''
-    mv $out/bin/app.py $out/bin/sclack
-    cp config.json $out/bin/
+    mkdir $out/share
+    # make the relative path for config.json absolute
+    substituteInPlace app.py --replace "'./config.json'" "'$out/share/config.json'"
+    cp config.json $out/share/
+    
+    install -m755 app.py $out/bin/sclack
   '';
 
 
diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 6a6cc44d66dc..cd2b8d4483bd 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, glibcLocales }:
+{ stdenv, buildPythonPackage, fetchPypi, glibcLocales, pythonPackages, setuptools }:
 
 buildPythonPackage rec {
   pname = "urwid";
@@ -9,9 +9,11 @@ buildPythonPackage rec {
     sha256 = "09nmi2nmvpcmbh3w3fb0dn0c7yp7r20i5pfcr6q722xh6mp8cw3q";
   };
 
+  propagatedBuildInputs = [ setuptools ];
+
   # tests need to be able to set locale
   LC_ALL = "en_US.UTF-8";
-  checkInputs = [ glibcLocales ];
+  checkInputs = [ glibcLocales pythonPackages.tox ];
 
   meta = with stdenv.lib; {
     description = "A full-featured console (xterm et al.) user interface library";
diff --git a/pkgs/development/python-modules/urwid_readline/default.nix b/pkgs/development/python-modules/urwid_readline/default.nix
index 1208542ac28a..7384dea88d38 100644
--- a/pkgs/development/python-modules/urwid_readline/default.nix
+++ b/pkgs/development/python-modules/urwid_readline/default.nix
@@ -1,18 +1,21 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonPackages, pytest }:
+{ stdenv, buildPythonPackage, fetchPypi, pythonPackages, pytest, glibcLocales, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "urwid_readline";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0i7rwxhs686lgzgbwfvl2niw5yhzwjncx8ql7n0sdpk7n6sxq9xq";
+    sha256 = "1dgxd9gwh5nx93v6h3snvbagi0ykwm5jc768ifgd2h2rnza7dqr4";
   };
 
-  checkInputs = [ pytest ];
+  checkInputs = [ pytestCheckHook glibcLocales ];
 
   buildInputs = with pythonPackages; [ urwid ];
 
+  # tests need to be able to set locale
+  LC_ALL = "en_US.UTF-8";
+
   meta = with stdenv.lib; {
     description = "A textbox edit widget for urwid that supports readline shortcuts";
     homepage = https://github.com/rr-/urwid_readline;
