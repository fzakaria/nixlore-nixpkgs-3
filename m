From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Ensure libvirtd is started after vswitch and add ability to configure how libvirtd guests are shutdown
Date: Thu, 12 Jun 2014 13:22:43 +0000
Message-ID: <2917.patch.b19bca48ac6e@nixpkgs.nixlore.dev>
In-Reply-To: <2917@nixpkgs.nixlore.dev>
References: <2917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2917/commits/b19bca48ac6e36515ac74db016e95be14f7f1a15
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix     | 24 +++++++++++++++++--
 nixos/modules/virtualisation/openvswitch.nix  |  2 +-
 .../development/libraries/libvirt/default.nix |  1 +
 3 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 725464c113c9..a898406488ed 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -57,6 +57,20 @@ in
           '';
       };
 
+    virtualisation.libvirtd.onShutdown =
+      mkOption {
+        type = types.enum ["shutdown" "suspend" ];
+        default = "suspend";
+        description =
+          ''
+            When shutting down / restarting the host what method should
+			be used to gracefully halt the guests. Setting to "shutdown"
+			will cause an ACPI shutdown of each guest. "suspend" will
+			attempt to save the state of the guests ready to restore on boot.
+          '';
+      };
+
+
   };
 
 
@@ -74,7 +88,8 @@ in
       { description = "Libvirt Virtual Machine Management Daemon";
 
         wantedBy = [ "multi-user.target" ];
-        after = [ "systemd-udev-settle.service" ];
+        after = [ "systemd-udev-settle.service" ]
+                ++ optional vswitch.enable "vswitchd.service";
 
         path = [ 
 			pkgs.bridge_utils 
@@ -157,7 +172,12 @@ in
             ${pkgs.libvirt}/etc/rc.d/init.d/libvirt-guests start || true
           '';
 
-        postStop = "${pkgs.libvirt}/etc/rc.d/init.d/libvirt-guests stop";
+        postStop = 
+			''
+			export PATH=${pkgs.gettext}/bin:$PATH
+			export ON_SHUTDOWN=${cfg.onShutdown}
+			${pkgs.libvirt}/etc/rc.d/init.d/libvirt-guests stop
+			'';
 
         serviceConfig.Type = "oneshot";
         serviceConfig.RemainAfterExit = true;
diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index c1579d94657c..8e74ac129144 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -99,7 +99,7 @@ in
       serviceConfig.RestartSec = 3;
       postStart =
         ''
-        ${cfg.package}/bin/ovs-vsctl --timeout 3 --retry --no-wait init
+		${cfg.package}/bin/ovs-vsctl --timeout 3 --retry --no-wait init
         '';
 
     };
diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index c69d787b0860..225403dbd41f 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
+    sed -i 's/ON_SHUTDOWN=suspend/ON_SHUTDOWN=''${ON_SHUTDOWN-suspend}/' $out/libexec/libvirt-guests.sh
     substituteInPlace $out/libexec/libvirt-guests.sh \
       --replace "$out/bin" "${gettext}/bin"
     wrapProgram $out/sbin/libvirtd \
