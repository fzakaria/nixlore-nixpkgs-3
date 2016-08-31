From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/59] callTest: allow tests to be run interactively
Date: Wed, 31 Aug 2016 05:14:45 +0000
Message-ID: <18142.patch.149531ec60be@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/149531ec60bedae8170fa73c21adec75fa5b9256
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/testing/default.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/lib/testing/default.nix b/lib/testing/default.nix
index 2e88954b9e0a..04aefd2d89ab 100644
--- a/lib/testing/default.nix
+++ b/lib/testing/default.nix
@@ -32,7 +32,7 @@ rec {
 
   */
 
-  callTest = file: { systems ? supportedSystems, ... } @ args: 
+  callTest = file: { systems ? supportedSystems, interactive ? false, ... } @ args:
     let
       # raw test function
       testFn = import file;
@@ -56,11 +56,20 @@ rec {
               else if singleTest
                    then testLib.makeTest test
                    else mapAttrs (k: v: testLib.makeTest v) test;
-      # generate test jobs for systens
-      testForSys = f: genAttrs systems (system: hydraJob ( f( mkTest({ inherit system; } // testArgs)) ) );
-      in 
-        if (drvTest || singleTest)
-           then testForSys id
-           else mapAttrs (k: _: testForSys (getAttr k)) dummyTest;
+      # function to prepare the test
+      prepTestFn = if interactive
+                   then (getAttr "driver")
+                   else hydraJob;
+      # check unsupported cases
+      runCheck = f: if (drvTest && interactive)
+                 then builtins.abort "Derivation tests cannot be run interactively"
+                 else f;
+      # generate test jobs for systems
+      testForSys = f: genAttrs systems (system: prepTestFn( f( mkTest({ inherit system; } // testArgs)) ) );
+      # fully prepared test
+      test = if (drvTest || singleTest)
+                then testForSys id
+                else mapAttrs (k: _: testForSys (getAttr k)) dummyTest;
+      in runCheck test;
 
 }
