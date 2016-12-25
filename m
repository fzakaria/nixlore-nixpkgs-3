From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/88] blivet: Run pocketlint tests in checkPhase
Date: Sun, 25 Dec 2016 06:11:16 +0000
Message-ID: <21403.patch.7b4c69635250@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/7b4c696352500483cc078460f4200da941856620
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far we had disabled the tests while referring to the NixOS VM test
instead. However, it's desirable to run as much tests as we can, so
let's run the pocketlint tests in checkPhase instead of skipping it
altogether.

In my case this is very useful because it would have caught a few errors
during development of the UUIDs pull request:

https://github.com/rhinstaller/blivet/pull/537

But even if we're not directly developing for the upstream project, this
also catches Nix-related errors, such as references against pyanaconda
which might still exist or exist again after an update.

I'm using a list to accumulate find arguments because I wanted to avoid
endless repetitions of -o -path xyz -prune.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../python-modules/blivet/default.nix         | 38 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 2d7a791e27ee..41de8e424dfd 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchFromGitHub, buildPythonPackage, python, isPy3k
 , libselinux, libblockdev, libbytesize, pyparted, pyudev
 , coreutils, utillinux, multipath-tools, lsof
+# Test dependencies
+, pocketlint, mock, writeScript
 }:
 
 buildPythonPackage rec {
@@ -70,6 +72,8 @@ buildPythonPackage rec {
       blivet/formats/__init__.py tests/formats_test/methods_test.py
   '';
 
+  checkInputs = [ pocketlint mock ];
+
   propagatedBuildInputs = [
     (libselinux.override { enablePython = true; inherit python; })
     libblockdev libbytesize pyparted pyudev
@@ -80,8 +84,38 @@ buildPythonPackage rec {
     cp -Rd tests "$tests/"
   '';
 
-  # Tests are in nixos/tests/blivet.nix.
-  doCheck = false;
+  # Real tests are in nixos/tests/blivet.nix, just run pylint here.
+  checkPhase = let
+    inherit (stdenv.lib)
+      intersperse concatLists concatMapStringsSep escapeShellArg;
+
+    # Create find arguments that ignore a certain path.
+    mkIgnorePath = path: [ "-path" "./${path}" "-prune" ];
+
+    # Match files that have "python" in their shebangs
+    matchPythonScripts = writeScript "match-python-scripts.sh" ''
+      #!${stdenv.shell}
+      head -n1 "$1" | grep -q '^#!.*python'
+    '';
+
+    # A list of arguments we're going to find in order to accumulate all the
+    # files we want to test. This replicates the default behaviour of
+    # pocketlint but with a few additional paths we want to have ignored.
+    findArgs = concatLists (intersperse ["-o"] (map mkIgnorePath [
+      # A set of paths we don't want to be tested.
+      "translation-canary" "build" "dist" "scripts" "nix_run_setup.py"
+    ])) ++ [
+      "-o" "-name" "*.py" "-exec" "grep" "-qFx" "# pylint: skip-file" "{}" ";"
+      "-o" "-type" "f" "("
+        # These searches for files we actually *want* to match:
+        "-name" "*.py" "-o" "-exec" matchPythonScripts "{}" ";"
+      ")"
+      # The actual test runner:
+      "-exec" python.interpreter "tests/pylint/runpylint.py"
+                                 # Pylint doesn't seem to pick up C modules:
+                                 "--extension-pkg-whitelist=_ped" "{}" "+"
+    ];
+  in "find ${concatMapStringsSep " " escapeShellArg findArgs}";
 
   meta = with stdenv.lib; {
     homepage = "https://fedoraproject.org/wiki/Blivet";
