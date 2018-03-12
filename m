From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] tests: allow checking exit codes to be non-special
Date: Mon, 12 Mar 2018 02:06:10 +0000
Message-ID: <36842.patch.ec0b416dafa2@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/ec0b416dafa23f6f09de101874632ec72ea16743
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/default.nix     |  5 ++++-
 tests/lib/default.nix | 18 ++++++++++++++----
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/tests/default.nix b/tests/default.nix
index 73eef49e5de2..3df6eec194ce 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -9,6 +9,9 @@ rec {
   pdf = callTest ./latex-zathura.nix {};
 
   coreutils-versions = test-lib.checkAllExecutables pkgs.coreutils {
-    skipRegex = "(false|test)";
+    skipRegexp = "(false|test)";
+  };
+  coreutils-exit-codes = test-lib.checkAllExecutables pkgs.coreutils {
+    outputRegexp = null;
   };
 }
diff --git a/tests/lib/default.nix b/tests/lib/default.nix
index 9acbfbc5ab62..b1657cda4db4 100644
--- a/tests/lib/default.nix
+++ b/tests/lib/default.nix
@@ -48,14 +48,24 @@ rec {
   '';
 
   checkAllExecutables = package: {
-    flags ? "--version", regexp ? ".", skipRegex ? "^$"
+    flags ? "--version", outputRegexp ? "."
+    , skipRegexp ? "^$", includeRegexp ? ".*"
+    , checkExitCode ? "test $exitCode -lt 126 || test $exitCode -gt 160"
   }: 
   runCommand "${package.name}-executable-check" {} ''
     mkdir "$out"
     for i in "${package}"/bin/*; do
-      if echo "$i" | grep -Ev ${lib.escapeShellArg skipRegex}; then
-        "$i" ${flags} | grep -E ${lib.escapeShellArg regexp} |
-          tee "$out/$(basename "$i")"
+      if echo "$i" | grep -E ${lib.escapeShellArg includeRegexp} |
+            grep -Ev ${lib.escapeShellArg skipRegexp}; then
+        ${ if outputRegexp != null then ''
+          "$i" ${flags} | grep -E ${lib.escapeShellArg outputRegexp} |
+            tee "$out/$(basename "$i")"
+        '' else ""}
+        ${ if checkExitCode != null then ''
+          exitCode="$(( "$i" ${flags} &> /dev/null && echo 0; ) || echo $?; )"
+          echo exit code: $exitCode
+          ${checkExitCode}
+        '' else ""}
       fi
     done
   '';
