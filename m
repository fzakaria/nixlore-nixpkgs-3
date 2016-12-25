From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/88] nixos/storage/disk: Make .match a submodule
Date: Sun, 25 Dec 2016 06:10:48 +0000
Message-ID: <21403.patch.d5bcbcd874e1@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d5bcbcd874e112439126f1a0aa8dcb668b9c6a5a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has the advantage of making it easier to set a default value and
also makes documentation a bit more "in place", so that we don't need to
write documentation about matches in storage.disk but in
storage.disk.*.match instead.

The default value is now match.name = diskName, where diskName is the
name defined by storage.disk.NAME.

Of course, we still have the limitation that we can't set multiple
matchers of the same type, but we can implement that easily by adding
another option "matchers" or "matches" that takes a list of matcher
submodules.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix |   5 -
 nixos/modules/tasks/storage/disk.nix    | 127 +++++++++++++-----------
 2 files changed, 71 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 44ae01d2ce70..f62e144e34e2 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -126,11 +126,6 @@ let
       description = "disk";
       isContainer = true;
       options = import ./disk.nix;
-      doc = ''
-        If no <option>match.*</option> options are set,
-        <option>match.name</option> is used with the attribute name set in
-        <option>storage.disk.$name</option>.
-      '';
     };
     partition = {
       description = "disk partition";
diff --git a/nixos/modules/tasks/storage/disk.nix b/nixos/modules/tasks/storage/disk.nix
index 89533dfa0884..310313920f82 100644
--- a/nixos/modules/tasks/storage/disk.nix
+++ b/nixos/modules/tasks/storage/disk.nix
@@ -1,4 +1,4 @@
-{ lib, config, ... }:
+{ name, lib, config, ... }:
 
 let
   inherit (lib) types mkOption;
@@ -12,7 +12,7 @@ let
     label.devPath = "/dev/disk/by-label";
     label.example = "nixos";
 
-    name.desc = "name";
+    name.desc = "device name";
     name.devPath = "/dev";
     name.example = "sda";
 
@@ -35,9 +35,63 @@ let
     type = types.nullOr types.str;
     default = null;
     inherit example;
-    description = "Match based on the ${desc}${maybeDevPath}.";
+    description = "Match based on a ${desc}${maybeDevPath}.";
   };
 
+  matcherOptions.options = {
+    physicalPos = mkOption {
+      type = types.nullOr (types.addCheck types.int (p: p > 0));
+      default = null;
+      example = 1;
+      description = ''
+        Match physical devices based on the position of the kernel's device
+        enumeration. Virtual devices such as <literal>/dev/loop0</literal> are
+        excluded from this.
+
+        The position is 1-indexed, thus the first device found is position
+        <literal>1</literal>.
+      '';
+    };
+
+    script = mkOption {
+      type = types.nullOr types.lines;
+      default = null;
+      example = ''
+        # Match on the first path that includes the disk specification name.
+        ls -1 /dev/*''${disk}*
+        # Match on Nth device found in /dev/sd*, where N is the integer within
+        # the disk's specification name.
+        ls -1 /dev/sd* | tail -n+''${disk//[^0-9]}
+      '';
+      description = ''
+        Match based on the shell script lines set here.
+
+        The script is expected to echo the full path of the matching device to
+        stdout. Only the first line is accepted and consecutive lines are
+        ignored.
+
+        Within the scripts scope there is a <varname>$disk</varname> variable
+        which is the name of the disk specification. For example if the disk to
+        be matched is defined as <option>storage.disk.foo.*</option> the
+        <varname>$disk</varname> variable would be set to
+        <literal>foo</literal>.
+
+        In addition the script is run within bash and has coreutils, sed and
+        util-linux in <envar>PATH</envar>, everything else needs to be
+        explicitly referenced using absolute paths.
+      '';
+    };
+
+    allowIncomplete = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Allow to match an incomplete device, like for example a degraded RAID
+        array.
+      '';
+    };
+  } // lib.mapAttrs (lib.const mkMatcherOption) matchers;
+
 in {
   options = {
     clear = mkOption {
@@ -57,59 +111,20 @@ in {
       '';
     };
 
-    match = {
-      physicalPos = mkOption {
-        type = types.nullOr (types.addCheck types.int (p: p > 0));
-        default = null;
-        example = 1;
-        description = ''
-          Match physical devices based on the position of the kernel's device
-          enumeration. Virtual devices such as <literal>/dev/loop0</literal>
-          are excluded from this.
-
-          The position is 1-indexed, thus the first device found is position
-          <literal>1</literal>.
-        '';
-      };
-
-      script = mkOption {
-        type = types.nullOr types.lines;
-        default = null;
-        example = ''
-          # Match on the first path that includes the disk specification name.
-          ls -1 /dev/*''${disk}*
-          # Match on Nth device found in /dev/sd*, where N is the integer
-          # within the disk's specification name.
-          ls -1 /dev/sd* | tail -n+''${disk//[^0-9]}
-        '';
-        description = ''
-          Match based on the shell script lines set here.
-
-          The script is expected to echo the full path of the matching device
-          to stdout. Only the first line is accepted and consecutive lines are
-          ignored.
-
-          Within the scripts scope there is a <varname>$disk</varname> variable
-          which is the name of the disk specification. For example if the disk
-          to be matched is defined as <option>storage.disk.foo.*</option> the
-          <varname>$disk</varname> variable would be set to
-          <literal>foo</literal>.
-
-          In addition the script is run within bash and has coreutils, sed and
-          util-linux in <envar>PATH</envar>, everything else needs to be
-          explicitly referenced using absolute paths.
-        '';
-      };
-
-      allowIncomplete = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Allow to match an incomplete device, like for example a degraded RAID
-          array.
-        '';
-      };
-    } // lib.mapAttrs (lib.const mkMatcherOption) matchers;
+    match = mkOption {
+      type = types.submodule matcherOptions;
+      default.name = name;
+      description = ''
+        Define a way how to match the given device.
+
+        If no <option>match.*</option> options are set,
+        <option>match.name</option> is used with the attribute name set as the
+        matching value in <option>storage.disk.$name</option>.
+
+        So a definition like <literal>storage.disk.sda = {}</literal> matches
+        <literal>/dev/sda</literal>.
+      '';
+    };
   };
 
   config = lib.mkIf config.initlabel {
