From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yarn2nix: init at 1.0.0
Date: Thu, 22 Feb 2018 15:13:54 +0000
Message-ID: <35340.patch.3841f0a42cca@nixpkgs.nixlore.dev>
In-Reply-To: <35340@nixpkgs.nixlore.dev>
References: <35340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35340/commits/3841f0a42cca8f1a4e1565b18ef44a183b35da9a
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/default.nix | 31 ++++++++++++++-------
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index 6346ad5bf7b5..b3ee038bff0f 100644
--- a/pkgs/development/tools/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix/default.nix
@@ -3,22 +3,32 @@
 let
   unlessNull = item: alt:
     if item == null then alt else item;
-in rec {
-  yarn2nixSource = fetchFromGitHub {
+
+  src = fetchFromGitHub {
     owner = "moretea";
     repo =  "yarn2nix";
-    rev = "d6e05a521bd92b2647bb7e853363d234f21b2cfd";
-    sha256 = "1nvpii9p41vrb6zvr8rqcvmycrl6lnzzaif85qj1aavizncgb4wy";
+    rev = "v1.0.0";
+    sha256 = "02bzr9j83i1064r1r34cn74z7ccb84qb5iaivwdplaykyyydl1k8";
   };
 
-  # Export yarn again to make it easier to find out which yarn was used.
-  inherit yarn;
-
   yarn2nix = mkYarnPackage {
+    inherit src;
+
     # yarn2nix is the only package that requires the yarnNix option.
     # All the other projects can auto-generate that file.
-    src = yarn2nixSource;
     yarnNix = ./yarn.nix;
+
+    passthru = {
+      inherit
+        defaultYarnFlags
+        linkNodeModulesHook
+        mkYarnModules
+        mkYarnNix
+        mkYarnPackage
+        # Export yarn again to make it easier to find out which yarn was used.
+        yarn
+        ;
+    };
   };
 
   # Generates the yarn.nix from the yarn.lock file
@@ -177,7 +187,7 @@ in rec {
         rm -rf $out/node_modules/${pname}/node_modules
 
         mkdir $out/bin
-        node ${"${yarn2nixSource}/nix/fixup_bin.js"} $out ${lib.concatStringsSep " " publishBinsFor_}
+        node ${"${src}/nix/fixup_bin.js"} $out ${lib.concatStringsSep " " publishBinsFor_}
 
         runHook postInstall
       '';
@@ -188,4 +198,5 @@ in rec {
 
       # TODO: populate meta automatically
     });
-}
+in
+  yarn2nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7dc6ba86f459..0154da786568 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5550,6 +5550,7 @@ with pkgs;
   yarn = callPackage ../development/tools/yarn  { };
 
   yarn2nix = callPackage ../development/tools/yarn2nix { };
+  inherit (yarn2nix) mkYarnPackage;
 
   yasr = callPackage ../applications/audio/yasr { };
 
