From: "hyperfekt" <adni.online@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-init: add ec2.userData option
Date: Wed, 26 Dec 2018 23:58:13 +0000
Message-ID: <52945.patch.0cb721dfa2c6@nixpkgs.nixlore.dev>
In-Reply-To: <52945@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945/commits/0cb721dfa2c64800e4961fe71dac8bf73cf88bf8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option prevents NixOS from copying invalid or outdated
configurations from EC2 user data.
---
 nixos/doc/manual/release-notes/rl-1909.xml   |  5 ++
 nixos/modules/virtualisation/amazon-init.nix | 87 +++++++++++++-------
 nixos/tests/ec2.nix                          | 11 ++-
 3 files changed, 73 insertions(+), 30 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index e0f71aadaba5..ba2fb8458ab8 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -263,6 +263,11 @@
        <literal>false</literal>.
      </para>
    </listitem>
+   <listitem>
+    <para>
+     Amazon EC2 images will no longer reset their configuration to that provided by the user data mechanism on every start. This can be changed using the <option>ec2.userData</option> option.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 8032b2c6d7ca..d76f469c9e45 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -1,54 +1,84 @@
-{ config, pkgs, ... }:
+{ config, pkgs, lib, ... }:
+
+with lib;
 
 let
+  markerPath = "/etc/nixos/.user-data-applied";
+
+  markerVariable = "NIXOS_USERDATA_MARKER";
+
+  markerMessage = ''
+    This file is a marker that this system has started with the 'ec2.userData' option
+    set to 'once' before and will therefore not copy its configuration from
+    potentially provided user data upon subsequent starts with the option set to
+    'once'.
+  '';
+
   script = ''
     #!${pkgs.runtimeShell} -eu
 
-    echo "attempting to fetch configuration from EC2 user data..."
-
     export HOME=/root
-    export PATH=${pkgs.lib.makeBinPath [ config.nix.package pkgs.systemd pkgs.gnugrep pkgs.gnused config.system.build.nixos-rebuild]}:$PATH
+    export PATH=${makeBinPath [ config.nix.package pkgs.systemd pkgs.gnugrep pkgs.gnused config.system.build.nixos-rebuild]}:$PATH
     export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
 
     userData=/etc/ec2-metadata/user-data
 
-    if [ -s "$userData" ]; then
-      # If the user-data looks like it could be a nix expression,
-      # copy it over. Also, look for a magic three-hash comment and set
-      # that as the channel.
-      if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
-        channels="$(grep '^###' "$userData" | sed 's|###\s*||')"
-        printf "%s" "$channels" | while read channel; do
-          echo "writing channel: $channel"
-        done
-
-        if [[ -n "$channels" ]]; then
-          printf "%s" "$channels" > /root/.nix-channels
-          nix-channel --update
-        fi
+    if [-z "$${markerVariable}"] || [ ! -e "${markerPath}" ]; then
+      if [ -s "$userData" ]; then
+        echo "attempting to copy configuration from EC2 user data..."
+
+        # If the user-data looks like it could be a nix expression,
+        # copy it over. Also, look for a magic three-hash comment and set
+        # that as the channel.
+        if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
+          channels="$(grep '^###' "$userData" | sed 's|###\s*||')"
+          printf "%s" "$channels" | while read channel; do
+            echo "writing channel: $channel"
+          done
+
+          if [[ -n "$channels" ]]; then
+            printf "%s" "$channels" > /root/.nix-channels
+            nix-channel --update
+          fi
 
-        echo "setting configuration from EC2 user data"
-        cp "$userData" /etc/nixos/configuration.nix
+          echo "setting configuration from EC2 user data"
+          cp "$userData" /etc/nixos/configuration.nix
+
+          if [ -n "$${markerVariable}" ]; then
+            echo "${markerMessage}" > "${markerPath}"
+          fi
+
+          nixos-rebuild switch
+        else
+          echo "user data does not appear to be a Nix expression; ignoring"
+          exit
+        fi
       else
-        echo "user data does not appear to be a Nix expression; ignoring"
+        echo "no EC2 user data to copy configuration from is available"
         exit
       fi
-    else
-      echo "no user data is available"
-      exit
     fi
-
-    nixos-rebuild switch
   '';
 in {
-  systemd.services.amazon-init = {
+  options.ec2.userData = mkOption {
+    type = types.enum [ "always" "never" "once" ];
+    default = "once";
+    description = ''
+      Whether to reconfigure the system from EC2 userdata on startup (overwrites the current configuration).
+      With <literal>once</literal>, if a file at <filename>${markerPath}</filename> already exists the reconfiguration will be skipped, otherwise it will be applied and the file created.
+    '';
+  };
+
+  config.systemd.services.amazon-init = mkIf (config.ec2.userData != "never") {
     inherit script;
     description = "Reconfigure the system from EC2 userdata on startup";
 
+    environment.${markerVariable} = mkIf (config.ec2.userData == "once") "true";
+
     wantedBy = [ "multi-user.target" ];
     after = [ "multi-user.target" ];
     requires = [ "network-online.target" ];
- 
+
     restartIfChanged = false;
     unitConfig.X-StopOnRemoval = false;
 
@@ -58,4 +88,3 @@ in {
     };
   };
 }
-
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 384fce67c227..2cc032b439a9 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -121,10 +121,19 @@ in {
     script = ''
       $machine->start;
       $machine->waitForFile("/etc/testFile");
-      $machine->succeed("cat /etc/testFile | grep -q 'whoa'");
+      $machine->succeed("grep -q 'whoa' /etc/testFile");
 
       $machine->waitForUnit("httpd.service");
       $machine->succeed("curl http://localhost | grep Valgrind");
+
+      $machine->waitForFile("/etc/nixos/.user-data-applied");
+      $machine->succeed("sed -i 's/testFile/bestFile/g' /etc/nixos/configuration.nix");
+      $machine->succeed("nixos-rebuild switch");
+      $machine->waitForFile("/etc/bestFile");
+      $machine->shutdown;
+      $machine->start;
+      $machine->succeed("nixos-rebuild switch");
+      $machine->succeed("grep -q 'whoa' /etc/bestFile");
     '';
   };
 }
