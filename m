From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] platformio: 4.0.3 -> 4.1.0
Date: Tue, 31 Dec 2019 15:19:20 +0000
Message-ID: <76742.patch.e31c4b00c733@nixpkgs.nixlore.dev>
In-Reply-To: <76742@nixpkgs.nixlore.dev>
References: <76742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76742/commits/e31c4b00c7335f5b6f93d6fe219ea03086f161c0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/platformio/core.nix  | 28 ++++++++++++-------
 .../arduino/platformio/fix-searchpath.patch   | 13 +++++----
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/arduino/platformio/core.nix b/pkgs/development/arduino/platformio/core.nix
index bfe216c6ad39..9c718ee1ba1b 100644
--- a/pkgs/development/arduino/platformio/core.nix
+++ b/pkgs/development/arduino/platformio/core.nix
@@ -1,12 +1,13 @@
 { stdenv, lib, buildPythonApplication, fetchFromGitHub
-, bottle, click, colorama
-, lockfile, pyserial, requests
+, bottle, click, colorama, marshmallow
+, lockfile, pyserial, requests, pyelftools
 , pytest, semantic-version, tox, tabulate
-, git
+, git, fetchpatch, jsondiff, clang-tools, cppcheck
 }:
 
 let
   args = lib.concatStringsSep " " ((map (e: "--deselect tests/${e}") [
+    "commands/test_check.py"
     "commands/test_ci.py::test_ci_boards"
     "commands/test_ci.py::test_ci_project_conf"
     "commands/test_ci.py::test_ci_lib_and_board"
@@ -37,6 +38,8 @@ let
     "test_misc.py::test_ping_internet_ips"
     "test_misc.py::test_platformio_cli"
     "test_pkgmanifest.py::test_packages"
+    "test_pkgmanifest.py::test_library_json_schema"
+    "test_pkgmanifest.py::test_platform_json_schema"
   ]) ++ (map (e: "--ignore=tests/${e}") [
     "commands/test_boards.py"
     "commands/test_platform.py"
@@ -47,35 +50,40 @@ let
 
 in buildPythonApplication rec {
   pname = "platformio";
-  version = "4.0.3";
+  version = "4.1.0";
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
   src = fetchFromGitHub {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "1naaa53cc7n7zyqggqjvvgkcq8cyzngdf904y9ag0x1vvb70f8j9";
+    sha256 = "10v9jw1zjfqr3wl6kills3cfp0ky7xbm1gc3z0n57wrqbc6cmz95";
   };
 
   propagatedBuildInputs =  [
     bottle click colorama git lockfile
     pyserial requests semantic-version
-    tabulate
+    tabulate pyelftools marshmallow
   ];
 
   HOME = "/tmp";
 
-  checkInputs = [ pytest tox ];
+  checkInputs = [ pytest tox jsondiff clang-tools cppcheck ];
 
   checkPhase = ''
     runHook preCheck
-
     py.test -v tests ${args}
-
     runHook postCheck
   '';
 
-  patches = [ ./fix-searchpath.patch ];
+  patches = [
+    ./fix-searchpath.patch
+    (fetchpatch {
+      url = "https://github.com/platformio/platformio-core/commit/442a7e357636522e844d95375c246644b21a7802.patch";
+      sha256 = "0a3kj3k02237gr2yk30gpwc6vm04dsd1wxldj4dsbzs4a9yyi70m";
+      excludes = ["HISTORY.rst"];
+    })
+  ];
 
   meta = with stdenv.lib; {
     broken = stdenv.isAarch64;
diff --git a/pkgs/development/arduino/platformio/fix-searchpath.patch b/pkgs/development/arduino/platformio/fix-searchpath.patch
index 1570cae1b193..264f810e9478 100644
--- a/pkgs/development/arduino/platformio/fix-searchpath.patch
+++ b/pkgs/development/arduino/platformio/fix-searchpath.patch
@@ -1,11 +1,12 @@
---- ./platformio/proc.py-old	2017-09-29 01:20:08.174548250 +0200
-+++ ./platformio/proc.py	2017-09-29 01:19:48.410485308 +0200
-@@ -164,7 +164,7 @@
-                 isdir(join(p, "click")) or isdir(join(p, "platformio")))
+diff -Naur --strip-trailing-cr -r platformio-core-4.1.0.org/platformio/proc.py platformio-core-4.1.0/platformio/proc.py
+--- platformio-core-4.1.0.org/platformio/proc.py	2019-11-07 14:54:20.000000000 +0000
++++ platformio-core-4.1.0/platformio/proc.py	2019-12-31 09:05:47.693515281 +0000
+@@ -167,7 +167,7 @@
+             conditions.append(isdir(join(p, "click")) or isdir(join(p, "platformio")))
          if all(conditions):
              _PYTHONPATH.append(p)
--    os.environ['PYTHONPATH'] = os.pathsep.join(_PYTHONPATH)
+-    os.environ["PYTHONPATH"] = os.pathsep.join(_PYTHONPATH)
 +    os.environ['PYTHONPATH'] = os.pathsep.join(sys.path)
  
  
- def get_serialports(filter_hwid=False):
+ def where_is_program(program, envpath=None):
