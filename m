From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add optional mypy support to makePythonWriter
Date: Tue, 16 Dec 2025 21:35:55 +0000
Message-ID: <471464.patch.f4472d28c2ac@nixpkgs.nixlore.dev>
In-Reply-To: <471464@nixpkgs.nixlore.dev>
References: <471464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471464/commits/f4472d28c2ac1f70d9d052df6d32ecb992484736
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 441f47120d7f..818676fb573e 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1213,7 +1213,10 @@ rec {
     {
       libraries ? [ ],
       flakeIgnore ? [ ],
+      mypyStrict ? false,
       doCheck ? true,
+      doCheckFlake8 ? doCheck && true,
+      doCheckMypy ? doCheck && true,
       ...
     }@args:
     let
@@ -1225,7 +1228,10 @@ rec {
       (removeAttrs args [
         "libraries"
         "flakeIgnore"
+        "mypyIgnore"
         "doCheck"
+        "doCheckFlake8"
+        "doCheckMypy"
       ])
       // {
         interpreter =
@@ -1234,9 +1240,17 @@ rec {
           else
             (python.withPackages (toFunction libraries)).interpreter;
         check = optionalString (python.isPy3k && doCheck) (
-          buildPackages.writers.writeDash "pythoncheck.sh" ''
-            exec ${buildPythonPackages.flake8}/bin/flake8 --show-source ${ignoreAttribute} "$1"
-          ''
+          buildPackages.writers.writeDash "pythoncheck.sh" (
+            optionalString doCheckFlake8 ''
+              ${lib.getExe buildPythonPackages.flake8} --show-source ${ignoreAttribute} "$1"
+            ''
+            + optionalString doCheckMypy ''
+              ${lib.getExe buildPythonPackages.mypy}      \
+                --show-error-context --no-error-summary   \
+                ${optionalString (mypyStrict) "--strict"} \
+                "$1"
+            ''
+          )
         );
       }
     ) name;
