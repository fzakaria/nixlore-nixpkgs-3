From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/88] nixos/storage/disk: Add apply function to script
Date: Sun, 25 Dec 2016 06:10:49 +0000
Message-ID: <21403.patch.0fb966196944@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/0fb96619694464cc26cfcdcdbbfb64d094ae8bf4
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this as ready to be instantiated derivation is better than doing
this within nixpart, because we can make sure that all dependencies we
need for that script are in place.

Note that I'm using ${pkgs.bash}/bin/bash instead of
${pkgs.stdenv.shell}, so that it's guaranteed that the documentation is
right even if stdenv.shell should change someday.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix |  4 ++--
 nixos/modules/tasks/storage/disk.nix    | 27 +++++++++++++++++++++----
 2 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index f62e144e34e2..8312cfd1834a 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, pkgs, lib, ... }:
 
 let
   inherit (lib) mkOption types;
@@ -125,7 +125,7 @@ let
     disk = {
       description = "disk";
       isContainer = true;
-      options = import ./disk.nix;
+      options = import ./disk.nix { inherit pkgs; };
     };
     partition = {
       description = "disk partition";
diff --git a/nixos/modules/tasks/storage/disk.nix b/nixos/modules/tasks/storage/disk.nix
index 310313920f82..756e1e557fd7 100644
--- a/nixos/modules/tasks/storage/disk.nix
+++ b/nixos/modules/tasks/storage/disk.nix
@@ -1,3 +1,5 @@
+{ pkgs }:
+
 { name, lib, config, ... }:
 
 let
@@ -58,11 +60,22 @@ let
       default = null;
       example = ''
         # Match on the first path that includes the disk specification name.
-        ls -1 /dev/*''${disk}*
+        for i in /dev/*''${disk}*; do echo "$i"; done
         # Match on Nth device found in /dev/sd*, where N is the integer within
         # the disk's specification name.
         ls -1 /dev/sd* | tail -n+''${disk//[^0-9]}
       '';
+      apply = script: let
+        scriptFile = pkgs.writeScript "match-${name}.sh" ''
+          #!${pkgs.bash}/bin/bash -e
+          set -o pipefail
+          shopt -s nullglob
+          export disk="$1" PATH=${lib.escapeShellArg (lib.makeBinPath [
+            pkgs.coreutils pkgs.gnused pkgs.utillinux pkgs.bash
+          ])}
+          ${script}
+        '';
+      in if script == null then null else scriptFile;
       description = ''
         Match based on the shell script lines set here.
 
@@ -76,9 +89,15 @@ let
         <varname>$disk</varname> variable would be set to
         <literal>foo</literal>.
 
-        In addition the script is run within bash and has coreutils, sed and
-        util-linux in <envar>PATH</envar>, everything else needs to be
-        explicitly referenced using absolute paths.
+        In addition the script is run within bash and has
+        <application>coreutils</application>, <application>GNU
+        sed</application> and <application>util-linux</application> in
+        <envar>PATH</envar>, everything else needs to be explicitly referenced
+        using absolute paths.
+
+        Within that shell the <literal>pipefail</literal> and
+        <literal>nullglob</literal> options are set in addition to
+        <literal>set -e</literal>, so any errors will cause the match to fail.
       '';
     };
 
