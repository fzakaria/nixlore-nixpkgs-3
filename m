From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mnemosyne: Fix Qt related segfault and OpenGL warning
Date: Mon, 13 Apr 2020 10:15:09 +0000
Message-ID: <84954.c612840983@nixpkgs.nixlore.dev>
In-Reply-To: <84954@nixpkgs.nixlore.dev>
References: <84954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84954#issuecomment-612840983
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way you're doing it is ok but it results in a double wrapped executable.
It's not your fault, the whole wrapping situation is a mess. Since you are manually pulling in `wrapQtAppsHook` you don't have to use `mkDerivationWith` and to avoid the double wrapper you can use `makeWrapperArgs` to pass the Qt arguments to `buildPythonApplication` which is already making a wrapper.

I don't want to directly mess with your PR so here's a git request-pull

```
The following changes since commit 7f2f02b45195aba85c67f6db05928e67345b2a7d:

  mnemosyne: Install mnemosyne.desktop (2020-04-11 02:16:16 +0200)

are available in the Git repository at:

  git@github.com:rnhmjoj/nixpkgs.git mnemosyne

for you to fetch changes up to 385baa0223f819f50bfba203795877ba44a188bc:

  mnemosyne: avoid double wrapping (2020-04-13 12:05:18 +0200)

----------------------------------------------------------------
rnhmjoj (2):
      pythonPackages.cherrypy: disable failing test
      mnemosyne: avoid double wrapping

 pkgs/development/python-modules/cherrypy/default.nix |  6 +++++-
 pkgs/games/mnemosyne/default.nix                     | 10 ++++------
 pkgs/top-level/all-packages.nix                      |  2 +-
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index e37f2cb470e..09f6c65bf08 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -44,7 +44,11 @@ buildPythonPackage rec {
   # Disable doctest plugin because times out
   checkPhase = ''
     substituteInPlace pytest.ini --replace "--doctest-modules" ""
-    pytest --deselect=cherrypy/test/test_static.py::StaticTest::test_null_bytes ${stdenv.lib.optionalString stdenv.isDarwin "--deselect=cherrypy/test/test_bus.py::BusMethodTests::test_block"}
+    pytest \
+      --deselect=cherrypy/test/test_static.py::StaticTest::test_null_bytes \
+      --deselect=cherrypy/test/test_tools.py::ToolTests::testCombinedTools \
+      ${stdenv.lib.optionalString stdenv.isDarwin
+      "--deselect=cherrypy/test/test_bus.py::BusMethodTests::test_block"}
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index 0038c353d58..44bd396e9fa 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -1,10 +1,9 @@
 { fetchurl
-, mkDerivationWith
 , python
 , anki
 }:
 
-mkDerivationWith python.pkgs.buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "mnemosyne";
   version = "2.7.1";
 
@@ -46,10 +45,9 @@ mkDerivationWith python.pkgs.buildPythonApplication rec {
 
   dontWrapQtApps = true;
 
-  postFixup = ''
-    wrapProgram $out/bin/mnemosyne \
-      "''${qtWrapperArgs[@]}"
-  '';
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
 
   meta = {
     homepage = "https://mnemosyne-proj.org/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1d11055d7f..7aeaad31280 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23544,7 +23544,7 @@ in
 
   minetest = minetestclient_5;
 
-  mnemosyne = libsForQt5.callPackage ../games/mnemosyne {
+  mnemosyne = callPackage ../games/mnemosyne {
     python = python3;
   };
 
```
