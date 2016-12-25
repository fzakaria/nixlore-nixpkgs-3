From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/88] blivet: Verify PEP8 compliance in checkPhase
Date: Sun, 25 Dec 2016 06:11:17 +0000
Message-ID: <21403.patch.6c9a0e0324e5@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/6c9a0e0324e52a8a59aefd4e25862371a69a2032
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also part of blivet's "make check", so I've included it for
completeness and almost verbatim because blivet does not comply to a few
points in PEP8, like when it comes to line length.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/python-modules/blivet/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 41de8e424dfd..22b791623768 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -2,7 +2,7 @@
 , libselinux, libblockdev, libbytesize, pyparted, pyudev
 , coreutils, utillinux, multipath-tools, lsof
 # Test dependencies
-, pocketlint, mock, writeScript
+, pocketlint, pep8, mock, writeScript
 }:
 
 buildPythonPackage rec {
@@ -72,7 +72,7 @@ buildPythonPackage rec {
       blivet/formats/__init__.py tests/formats_test/methods_test.py
   '';
 
-  checkInputs = [ pocketlint mock ];
+  checkInputs = [ pocketlint pep8 mock ];
 
   propagatedBuildInputs = [
     (libselinux.override { enablePython = true; inherit python; })
@@ -84,7 +84,7 @@ buildPythonPackage rec {
     cp -Rd tests "$tests/"
   '';
 
-  # Real tests are in nixos/tests/blivet.nix, just run pylint here.
+  # Real tests are in nixos/tests/blivet.nix, just run pylint and pep8 here.
   checkPhase = let
     inherit (stdenv.lib)
       intersperse concatLists concatMapStringsSep escapeShellArg;
@@ -115,7 +115,10 @@ buildPythonPackage rec {
                                  # Pylint doesn't seem to pick up C modules:
                                  "--extension-pkg-whitelist=_ped" "{}" "+"
     ];
-  in "find ${concatMapStringsSep " " escapeShellArg findArgs}";
+  in ''
+    find ${concatMapStringsSep " " escapeShellArg findArgs}
+    pep8 --ignore=E501,E402,E731 blivet/ tests/ examples/
+  '';
 
   meta = with stdenv.lib; {
     homepage = "https://fedoraproject.org/wiki/Blivet";
