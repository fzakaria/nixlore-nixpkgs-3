From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Improvements for declarative containers.
Date: Thu, 19 Jun 2014 20:45:52 +0000
Message-ID: <3021.patch.2d41a2a63328@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/2d41a2a63328ee8d84c3f97a7e5e9f174c74c475
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use unique service units for each container rather than using
templates (containers@xxx) to work around reloading issues.

* Fix triggering of switching to new container configuration when
the container's config has changed.

* Add new options: `macvlanInterface`, `macvlanAddress` and
`macvlanPrefixLength` to enable a macvlan interface within the
container (eth1).

* Do not force a veth pair to be created when `privateNetwork` is
true (Sometimes you just want to isolate the container).

* veth pairs are now created only when `localAddress` or `hostAddress`
are set.

* Add a `wantedBy` option so that you can control when the container
unit should be started (defaults to `multi-user.target`).
---
 nixos/modules/virtualisation/containers.nix | 193 ++++++++++++++------
 1 file changed, 139 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index d0d04d9a1e5d..d373d747a15f 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -18,10 +18,10 @@ let
   containerInit = pkgs.writeScript "container-init"
     ''
       #! ${pkgs.stdenv.shell} -e
-
+      
       # Initialise the container side of the veth pair.
-      if [ "$PRIVATE_NETWORK" = 1 ]; then
-        ip link set host0 name eth0
+	  if [ -n "$HOST_ADDRESS" ] || [ -n "$LOCAL_ADDRESS" ]; then
+		ip link set host0 name eth0
         ip link set dev eth0 up
         if [ -n "$HOST_ADDRESS" ]; then
           ip route add $HOST_ADDRESS dev eth0
@@ -30,7 +30,16 @@ let
         if [ -n "$LOCAL_ADDRESS" ]; then
           ip addr add $LOCAL_ADDRESS dev eth0
         fi
-      fi
+	  fi
+
+	  # Initialise the container side of the macvlan interface.
+	  if [ -n "$MACVLANS" ]; then
+		ip link set mv-$MACVLANS name eth1
+	    ip link set dev eth1 up
+	    if [ -n "$MACVLAN_ADDRESS" ]; then
+	      ip addr add $MACVLAN_ADDRESS dev eth1
+	    fi
+	  fi
 
       exec "$1"
     '';
@@ -79,13 +88,11 @@ in
               type = types.bool;
               default = false;
               description = ''
-                Whether to give the container its own private virtual
-                Ethernet interface.  The interface is called
-                <literal>eth0</literal>, and is hooked up to the interface
-                <literal>ve-<replaceable>container-name</replaceable></literal>
-                on the host.  If this option is not set, then the
-                container shares the network interfaces of the host,
-                and can bind to any port on any interface.
+                Whether to give the container its own private network namespace.  
+				This option is implied if setting <option>hostAddress</option>,
+				<option>localAddress</option> or <option>macvlanInterface</option>
+                If this option is not set, then the container shares the network 
+				interfaces of the host, and can bind to any port on any interface.
               '';
             };
 
@@ -94,7 +101,11 @@ in
               default = null;
               example = "10.231.136.1";
               description = ''
-                The IPv4 address assigned to the host interface.
+                The IPv4 address assigned to the host-side of a veth pair.
+				Setting <option>hostAddress</option> or <option>localAddress</option>
+				will create a veth pair with one side in the container appearing as 
+				<literal>eth0</literal>, and the other side in the host as 
+				<literal>ve-<replaceable>container-name</replaceable></literal>.
               '';
             };
 
@@ -103,8 +114,55 @@ in
               default = null;
               example = "10.231.136.2";
               description = ''
-                The IPv4 address assigned to <literal>eth0</literal>
-                in the container.
+                The IPv4 address assigned to the container-side of a veth pair
+				(<literal>eth0</literal> in the container).
+				Setting <option>hostAddress</option> or <option>localAddress</option>
+				will create a veth pair with one side in the container appearing as 
+				<literal>eth0</literal>, and the other side in the host as 
+				<literal>ve-<replaceable>container-name</replaceable></literal>.
+              '';
+            };
+
+            macvlanInterface = mkOption {
+              type = types.nullOr types.string;
+              default = null;
+              example = "enp1s1";
+              description = ''
+                When this option is set an <literal>eth1</literal> interface
+				will be available within the container that bridges to the host's
+				physical network using macvlan.
+				Note: while macvlan interfaces allow your containers to be accessable 
+				via the the same physical network as the specified host interface, you 
+				may not be able to communicate between the host itself and container.
+              '';
+            };
+			
+            macvlanAddress = mkOption {
+              type = types.nullOr types.string;
+              default = null;
+              example = "10.231.136.2";
+              description = ''
+                The IPv4 address assigned to <literal>eth1</literal>
+                (the macvlan interface) in the container.
+              '';
+            };
+
+            macvlanPrefixLength = mkOption {
+              type = types.nullOr types.int;
+              default = 32;
+              example = 16;
+              description = ''
+				The network prefix length for the macvlan interface.
+              '';
+            };
+
+            wantedBy = mkOption {
+              type = types.listOf types.str;
+              default = [ "multi-user.target" ];
+              description = ''
+				List of systemd units/targets that should cause this
+				container to start. Set to <literal>[]</literal> if
+				you do not want this container to start.
               '';
             };
 
@@ -156,15 +214,21 @@ in
 
   config = mkIf (!config.boot.isContainer) {
 
-    systemd.services."container@" =
-      { description = "Container '%i'";
+    systemd.services = mapAttrs (name: cfg: { 
 
-        unitConfig.RequiresMountsFor = [ "/var/lib/containers/%i" ];
+		wantedBy = cfg.wantedBy;
+		wants = [ "network.target" ];
+		after = [ "network.target" ];
+		
+		description = "Container '${name}'";
+
+        unitConfig.RequiresMountsFor = [ "/var/lib/containers/${name}" ];
 
         path = [ pkgs.iproute ];
 
-        environment.INSTANCE = "%i";
-        environment.root = "/var/lib/containers/%i";
+        environment = {
+			root = "/var/lib/containers/${name}";
+		};
 
         preStart =
           ''
@@ -184,10 +248,14 @@ in
             fi
 
             mkdir -p -m 0755 \
-              "/nix/var/nix/profiles/per-container/$INSTANCE" \
-              "/nix/var/nix/gcroots/per-container/$INSTANCE"
+              "/nix/var/nix/profiles/per-container/${name}" \
+              "/nix/var/nix/gcroots/per-container/${name}"
 
             if [ "$PRIVATE_NETWORK" = 1 ]; then
+              extraFlags+=" --private-network"
+            fi
+
+            if [ -n "$HOST_ADDRESS" ] || [ -n "$LOCAL_ADDRESS" ]; then
               extraFlags+=" --network-veth"
             fi
 
@@ -197,23 +265,25 @@ in
 
             # If the host is 64-bit and the container is 32-bit, add a
             # --personality flag.
-            ${optionalString (config.nixpkgs.system == "x86_64-linux") ''
-              if [ "$(< ''${SYSTEM_PATH:-/nix/var/nix/profiles/per-container/$INSTANCE/system}/system)" = i686-linux ]; then
+            '' + optionalString (config.nixpkgs.system == "x86_64-linux") ''
+              if [ "$(< ''${SYSTEM_PATH:-/nix/var/nix/profiles/per-container/${name}/system}/system)" = i686-linux ]; then
                 extraFlags+=" --personality=x86"
               fi
-            ''}
+			'' + ''
 
             exec ${config.systemd.package}/bin/systemd-nspawn \
               --keep-unit \
-              -M "$INSTANCE" -D "$root" $extraFlags \
+              -M "${name}" -D "$root" $extraFlags \
               --bind-ro=/nix/store \
               --bind-ro=/nix/var/nix/db \
               --bind-ro=/nix/var/nix/daemon-socket \
-              --bind="/nix/var/nix/profiles/per-container/$INSTANCE:/nix/var/nix/profiles" \
-              --bind="/nix/var/nix/gcroots/per-container/$INSTANCE:/nix/var/nix/gcroots" \
+              --bind="/nix/var/nix/profiles/per-container/${name}:/nix/var/nix/profiles" \
+              --bind="/nix/var/nix/gcroots/per-container/${name}:/nix/var/nix/gcroots" \
               --setenv PRIVATE_NETWORK="$PRIVATE_NETWORK" \
               --setenv HOST_ADDRESS="$HOST_ADDRESS" \
               --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
+              --setenv MACVLANS="$MACVLANS" \
+              --setenv MACVLAN_ADDRESS="$MACVLAN_ADDRESS" \
               --setenv PATH="$PATH" \
               ${containerInit} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
           '';
@@ -226,8 +296,8 @@ in
             read x < $root/var/lib/startup-done
             rm -f $root/var/lib/startup-done
 
-            if [ "$PRIVATE_NETWORK" = 1 ]; then
-              ifaceHost=ve-$INSTANCE
+            if [ -n "$HOST_ADDRESS" ] || [ -n "$LOCAL_ADDRESS" ]; then
+              ifaceHost=ve-${name}
               ip link set dev $ifaceHost up
               if [ -n "$HOST_ADDRESS" ]; then
                 ip addr add $HOST_ADDRESS dev $ifaceHost
@@ -240,46 +310,61 @@ in
 
         preStop =
           ''
-            machinectl poweroff "$INSTANCE"
+            machinectl poweroff "${name}"
           '';
 
         restartIfChanged = false;
-        #reloadIfChanged = true; # FIXME
+        reloadIfChanged = true;
 
+		# If the network configuration has changed, then trigger a reboot of the
+		# container to setup the new interfaces, otherwise just rebuild the config
+		# within the container without restarting.
         serviceConfig.ExecReload = pkgs.writeScript "reload-container"
-          ''
-            #! ${pkgs.stdenv.shell} -e
-            SYSTEM_PATH=/nix/var/nix/profiles/system
-            echo $SYSTEM_PATH/bin/switch-to-configuration test | \
-              ${pkgs.socat}/bin/socat unix:$root/var/lib/run-command.socket -
+          ''#!${pkgs.stdenv.shell}
+			SYSTEM_PATH="''${SYSTEM_PATH:-/nix/var/nix/profiles/system}"
+			echo $SYSTEM_PATH/bin/switch-to-configuration test | \
+			  ${pkgs.socat}/bin/socat unix:$root/var/lib/run-command.socket -
           '';
 
-        serviceConfig.SyslogIdentifier = "container %i";
+        serviceConfig.SyslogIdentifier = "container ${name}";
+
+        serviceConfig.EnvironmentFile = "-/etc/containers/${name}.conf";
 
-        serviceConfig.EnvironmentFile = "-/etc/containers/%i.conf";
-      };
+    }) config.containers;
 
-    # Generate a configuration file in /etc/containers for each
+	# Generate a configuration file in /etc/containers for each
     # container so that container@.target can get the container
     # configuration.
-    environment.etc = mapAttrs' (name: cfg: nameValuePair "containers/${name}.conf"
-      { text =
-          ''
-            SYSTEM_PATH=${cfg.path}
-            ${optionalString cfg.privateNetwork ''
-              PRIVATE_NETWORK=1
-              ${optionalString (cfg.hostAddress != null) ''
+    environment.etc = mapAttrs' (name: cfg: nameValuePair "containers/${name}.conf" { 
+		text = 
+			''
+			SYSTEM_PATH=${cfg.path}
+			'' 
+			+ (optionalString (  cfg.privateNetwork 
+							  || cfg.localAddress!=null
+							  || cfg.hostAddress!=null
+							  || cfg.macvlanInterface!=null)
+				''
+	            PRIVATE_NETWORK=1
+		        '')
+			+ (optionalString (cfg.hostAddress != null) 
+				''
                 HOST_ADDRESS=${cfg.hostAddress}
-              ''}
-              ${optionalString (cfg.localAddress != null) ''
+				'')
+            + (optionalString (cfg.localAddress != null) 
+				''
                 LOCAL_ADDRESS=${cfg.localAddress}
-              ''}
-            ''}
-          '';
+				'')
+            + (optionalString (cfg.macvlanInterface != null) 
+				''
+                MACVLANS=${cfg.macvlanInterface}
+				'')
+            + (optionalString (cfg.macvlanAddress != null) 
+				''
+                MACVLAN_ADDRESS=${cfg.macvlanAddress}/${toString cfg.macvlanPrefixLength}
+				'');
       }) config.containers;
 
-    # FIXME: auto-start containers.
-
     # Generate /etc/hosts entries for the containers.
     networking.extraHosts = concatStrings (mapAttrsToList (name: cfg: optionalString (cfg.localAddress != null)
       ''
