From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] pkgs/python/python-packages-base: inline function used once
Date: Tue, 24 Nov 2026 19:50:43 +0000
Message-ID: <592689.patch.a2991fb70459@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/a2991fb70459555fbcc2e79e8c8f38dc0bec1856
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 47 ++++++++++---------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index cc671f5697de..6d6e625cc4e1 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -59,33 +59,34 @@ let
           else
             origArgs';
         result = f origArgs;
-        overrideWith =
-          newArgs:
-          # Only build a fixed-point when origArgs or newArgs are functions
-          # or when we need to handle the `disabled` argument taken by `<pkg>.overridePyhtonAttrs`
-          # to reduce allocation/GC.
-          if isFunction origArgs || isFunction newArgs || newArgs ? disabled then
-            # In-lined `lib.extends` with custom filter logic.
-            finalAttrs:
-            let
-              previousArgs = if isFunction origArgs then origArgs finalAttrs else origArgs;
-              updatingArgs = if isFunction newArgs then toExtension newArgs finalAttrs previousArgs else newArgs;
-            in
-            if updatingArgs ? disabled then
-              # Remove disabled from newArgs
-              # and add `meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs`.
-              recursiveUpdate (
-                previousArgs // removeAttrs updatingArgs boilerplateDisabledAttrNames
-              ) boilerplateProblems
-            else
-              previousArgs // updatingArgs
-          else
-            origArgs // newArgs;
       in
       if isAttrs result then
         result
         // {
-          overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+          overridePythonAttrs =
+            newArgs:
+            makeOverridablePythonPackage f (
+              # Only build a fixed-point when origArgs or newArgs are functions
+              # or when we need to handle the `disabled` argument taken by `<pkg>.overridePyhtonAttrs`
+              # to reduce allocation/GC.
+              if isFunction origArgs || isFunction newArgs || newArgs ? disabled then
+                # In-lined `lib.extends` with custom filter logic.
+                finalAttrs:
+                let
+                  previousArgs = if isFunction origArgs then origArgs finalAttrs else origArgs;
+                  updatingArgs = if isFunction newArgs then toExtension newArgs finalAttrs previousArgs else newArgs;
+                in
+                if updatingArgs ? disabled then
+                  # Remove disabled from newArgs
+                  # and add `meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs`.
+                  recursiveUpdate (
+                    previousArgs // removeAttrs updatingArgs boilerplateDisabledAttrNames
+                  ) boilerplateProblems
+                else
+                  previousArgs // updatingArgs
+              else
+                origArgs // newArgs
+            );
           overrideAttrs =
             newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
         }
