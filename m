From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Use unit templates for containers but only consider a unit as a 'template instance' during switch if it does not have a unit file.
Date: Thu, 19 Jun 2014 20:45:56 +0000
Message-ID: <3021.patch.6e36619b277f@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/6e36619b277f78ece1bb81b79b5651897e46a2bf
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../activation/switch-to-configuration.pl     |  9 ++-
 nixos/modules/virtualisation/containers.nix   | 66 +++++++++++--------
 2 files changed, 46 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 12012698efe3..9674a6896bed 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -131,11 +131,16 @@ my $activePrev = getActiveUnits;
 while (my ($unit, $state) = each %{$activePrev}) {
     my $baseUnit = $unit;
 
-    # Recognise template instances.
-    $baseUnit = "$1\@.$2" if $unit =~ /^(.*)@[^\.]*\.(.*)$/;
     my $prevUnitFile = "/etc/systemd/system/$baseUnit";
     my $newUnitFile = "$out/etc/systemd/system/$baseUnit";
 
+    # Detect template instances.
+    if (!-e $prevUnitFile && !-e $newUnitFile && $unit =~ /^(.*)@[^\.]*\.(.*)$/) {
+      $baseUnit = "$1\@.$2";
+      $prevUnitFile = "/etc/systemd/system/$baseUnit";
+      $newUnitFile = "$out/etc/systemd/system/$baseUnit";
+    }
+
     my $baseName = $baseUnit;
     $baseName =~ s/\.[a-z]*$//;
 
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 10263e2749a0..87e0dec147c7 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -211,21 +211,18 @@ in
   };
 
 
-  config = mkIf (!config.boot.isContainer) {
+  config = mkIf (!config.boot.isContainer) (let
+  
+    unit = { 
 
-    systemd.services = mapAttrs (name: cfg: { 
+      description = "Container '%i'";
 
-      wantedBy = cfg.wantedBy;
-      wants = [ "network.target" ];
-      after = [ "network.target" ];
-    
-      description = "Container '${name}'";
-
-      unitConfig.RequiresMountsFor = [ "/var/lib/containers/${name}" ];
+      unitConfig.RequiresMountsFor = [ "/var/lib/containers/%i" ];
 
       path = [ pkgs.iproute ];
 
-      environment.root = "/var/lib/containers/${name}";
+      environment.INSTANCE = "%i";
+      environment.root = "/var/lib/containers/%i";
 
       preStart =
           ''
@@ -245,8 +242,8 @@ in
             fi
 
             mkdir -p -m 0755 \
-              "/nix/var/nix/profiles/per-container/${name}" \
-              "/nix/var/nix/gcroots/per-container/${name}"
+              "/nix/var/nix/profiles/per-container/$INSTANCE" \
+              "/nix/var/nix/gcroots/per-container/$INSTANCE"
 
             if [ "$PRIVATE_NETWORK" = 1 ]; then
               extraFlags+=" --private-network"
@@ -263,19 +260,19 @@ in
             # If the host is 64-bit and the container is 32-bit, add a
             # --personality flag.
             '' + optionalString (config.nixpkgs.system == "x86_64-linux") ''
-              if [ "$(< ''${SYSTEM_PATH:-/nix/var/nix/profiles/per-container/${name}/system}/system)" = i686-linux ]; then
+              if [ "$(< ''${SYSTEM_PATH:-/nix/var/nix/profiles/per-container/$INSTANCE/system}/system)" = i686-linux ]; then
                 extraFlags+=" --personality=x86"
               fi
             '' + ''
 
             exec ${config.systemd.package}/bin/systemd-nspawn \
               --keep-unit \
-              -M "${name}" -D "$root" $extraFlags \
+              -M "$INSTANCE" -D "$root" $extraFlags \
               --bind-ro=/nix/store \
               --bind-ro=/nix/var/nix/db \
               --bind-ro=/nix/var/nix/daemon-socket \
-              --bind="/nix/var/nix/profiles/per-container/${name}:/nix/var/nix/profiles" \
-              --bind="/nix/var/nix/gcroots/per-container/${name}:/nix/var/nix/gcroots" \
+              --bind="/nix/var/nix/profiles/per-container/$INSTANCE:/nix/var/nix/profiles" \
+              --bind="/nix/var/nix/gcroots/per-container/$INSTANCE:/nix/var/nix/gcroots" \
               --setenv PRIVATE_NETWORK="$PRIVATE_NETWORK" \
               --setenv HOST_ADDRESS="$HOST_ADDRESS" \
               --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
@@ -294,7 +291,7 @@ in
             rm -f $root/var/lib/startup-done
 
             if [ -n "$HOST_ADDRESS" ] || [ -n "$LOCAL_ADDRESS" ]; then
-              ifaceHost=ve-${name}
+              ifaceHost=ve-$INSTANCE
               ip link set dev $ifaceHost up
               if [ -n "$HOST_ADDRESS" ]; then
                 ip addr add $HOST_ADDRESS dev $ifaceHost
@@ -307,12 +304,10 @@ in
 
       preStop =
           ''
-            machinectl poweroff "${name}"
+            machinectl poweroff "%i"
           '';
 
       restartIfChanged = false;
-      reloadIfChanged = true;
-	  restartTriggers = [ cfg.path ];
 
       # TODO: If the network configuration has changed, then trigger a full reboot of the
       # container to setup the new interfaces, otherwise just rebuild the config
@@ -324,19 +319,36 @@ in
               ${pkgs.socat}/bin/socat unix:$root/var/lib/run-command.socket -
           '';
 
-      serviceConfig.SyslogIdentifier = "container ${name}";
+      serviceConfig.SyslogIdentifier = "container %i";
 
-      serviceConfig.EnvironmentFile = "-/etc/containers/${name}.conf";
+      serviceConfig.EnvironmentFile = "-/etc/containers/%i.conf";
 
-    }) config.containers;
+    };
+
+  in {
+
+    systemd.services = listToAttrs (
+      # The generic container template used by imperative containers
+      [{ name = "container@"; value = unit; }]
+      # declarative containers 
+      ++ (mapAttrsToList (name: cfg: nameValuePair "container@${name}" (
+        unit // {
+          wantedBy = cfg.wantedBy;
+          wants = [ "network.target" ];
+          after = [ "network.target" ];
+          restartTriggers = [ cfg.path ];
+          reloadIfChanged = true;
+        }
+      )) config.containers));
 
     # Generate a configuration file in /etc/containers for each
     # container so that container@.target can get the container
     # configuration.
     environment.etc = mapAttrs' (name: cfg: nameValuePair "containers/${name}.conf" { 
-      text = ''
-	  SYSTEM_PATH=${cfg.path}
-	  '' 
+      text = 
+      ''
+      SYSTEM_PATH=${cfg.path}
+      '' 
         + (optionalString ( cfg.privateNetwork 
                          || cfg.localAddress!=null
                          || cfg.hostAddress!=null
@@ -372,5 +384,5 @@ in
 
     environment.systemPackages = [ nixos-container ];
 
-  };
+  });
 }
