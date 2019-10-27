From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] aspellDicts: fix buildTxtDict
Date: Sun, 27 Oct 2019 10:49:47 +0000
Message-ID: <72074.patch.53cab74ff30a@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/53cab74ff30ad2efb89dadfc91bbcbc136fd6b9a
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/aspell/dictionaries.nix           | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 05a1c95c81f0..c8a43de5bfcd 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -45,7 +45,10 @@ let
 
       dontAddPrefix = true;
 
-      preBuild = "makeFlagsArray=(dictdir=$out/lib/aspell datadir=$out/lib/aspell)";
+      makeFlags = [
+        "dictdir=${placeholder "out"}/lib/aspell"
+        "datadir=${placeholder "out"}/lib/aspell"
+      ];
 
       meta = {
         description = "Aspell dictionary for ${fullName}";
@@ -108,6 +111,8 @@ let
   buildTxtDict =
     {langInputs ? [], ...}@args:
     buildDict ({
+      dontUnpack = true;
+
       propagatedUserEnvPackages = langInputs;
 
       preBuild = ''
@@ -152,8 +157,6 @@ let
           done
         }
       '';
-
-      phases = [ "preBuild" "buildPhase" "installPhase" ];
     } // args);
 
 in rec {
@@ -905,7 +908,11 @@ in rec {
 
     langInputs = [ en ];
 
-    buildPhase = "cat $src | aspell-affix en-computers --dont-validate-words --lang=en";
+    buildPhase = ''
+      runHook preBuild
+      cat $src | aspell-affix en-computers --dont-validate-words --lang=en
+      runHook postBuild
+    '';
     installPhase = "aspell-install en-computers";
 
     meta = {
@@ -930,8 +937,10 @@ in rec {
     langInputs = [ en ];
 
     buildPhase = ''
+      runHook preBuild
       cat $src1 | aspell-plain en_US-science --dont-validate-words --lang=en
       cat $src2 | aspell-plain en_GB-science --dont-validate-words --lang=en
+      runHook postBuild
     '';
     installPhase = "aspell-install en_US-science en_GB-science";
 
