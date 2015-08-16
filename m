From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services.nsd.zones.<name>.data: Do not interpret '$' sign.
Date: Sun, 16 Aug 2015 19:38:58 +0000
Message-ID: <9284.patch.72381de2000f@nixpkgs.nixlore.dev>
In-Reply-To: <9284@nixpkgs.nixlore.dev>
References: <9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9284/commits/72381de2000f9e5bf66c49f2d7aae9776f741d78
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nsd.nix | 17 +++++------------
 nixos/tests/nsd.nix                       |  2 ++
 pkgs/build-support/trivial-builders.nix   | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index 36d9f5d2f166..6d0d9ebbbd7c 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -17,18 +17,11 @@ let
     zoneStats  = length (collect (x: (x.zoneStats or null) != null) cfg.zones) > 0;
   };
 
-  zoneFiles = pkgs.stdenv.mkDerivation {
-    preferLocalBuild = true;
-    name = "nsd-env";
-    buildCommand = concatStringsSep "\n"
-      [ "mkdir -p $out"
-        (concatStrings (mapAttrsToList (zoneName: zoneOptions: ''
-          cat > "$out/${zoneName}" <<_EOF_
-          ${zoneOptions.data}
-          _EOF_
-        '') zoneConfigs))
-      ];
-  };
+  # Create a directory which contains all zone files named `zoneName`.
+  zoneFiles = pkgs.copyJoin "nsd-env"
+    (flip mapAttrsToList zoneConfigs (zoneName: zoneOptions:
+       pkgs.writeTextDir zoneName zoneOptions.data
+    ));
 
   configFile = pkgs.writeText "nsd.conf" ''
     server:
diff --git a/nixos/tests/nsd.nix b/nixos/tests/nsd.nix
index 0b1082056f6f..c15132b8c99a 100644
--- a/nixos/tests/nsd.nix
+++ b/nixos/tests/nsd.nix
@@ -45,6 +45,8 @@ in import ./make-test.nix ({ pkgs, ...} : {
         ns AAAA dead:beef::1
       '';
       services.nsd.zones."deleg.example.com.".data = ''
+        $ORIGIN deleg.example.com.
+        $TTL 3600
         @ SOA ns.example.com noc.example.com 666 7200 3600 1209600 3600
         @ A 9.8.7.6
         @ AAAA fedc::bbaa
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 9203425b20ae..0ff963ce4630 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -55,6 +55,23 @@ rec {
       '';
 
 
+  # This is identical to symlinkJoin, except that in some cases program do
+  # not trust symbolic links for security reasons, so we have to copy files.
+  copyJoin = name: paths:
+    runCommand name { inherit paths; }
+      ''
+        set -x
+        mkdir -p $out
+        for i in $paths; do
+          (cd $i; find . -type d) | while read d; do
+            mkdir -p $out/$dir
+          done
+          (cd $i; find . \! -type d) | while read f; do
+            cp $i/$f $out/$f
+          done
+        done
+      '';
+
   # Make a package that just contains a setup hook with the given contents.
   makeSetupHook = { deps ? [], substitutions ? {} }: script:
     runCommand "hook" substitutions
