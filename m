From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] networkd: don't managed interfaces setting up by script
Date: Mon, 22 Oct 2018 08:42:21 +0000
Message-ID: <48811.patch.e3d3d44707de@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811/commits/e3d3d44707de52d735f9ac879b2cc2a66aab1e4d
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerotierone.nix   | 1 +
 nixos/modules/tasks/network-interfaces-scripted.nix | 9 ++++++---
 nixos/modules/tasks/network-interfaces-systemd.nix  | 2 ++
 nixos/modules/tasks/network-interfaces.nix          | 8 ++++++++
 4 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 764af3846fe5..5745d9d0b652 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -58,6 +58,7 @@ in
 
     # ZeroTier does not issue DHCP leases, but some strangers might...
     networking.dhcpcd.denyInterfaces = [ "zt*" ];
+    networking.networkdUnmanagedInterfaces = mkDefault "zt*";
 
     # ZeroTier receives UDP transmissions
     networking.firewall.allowedUDPPorts = [ cfg.port ];
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 1726d05115ea..da0fe9631285 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -476,9 +476,9 @@ let
               # Remove Dead Interfaces
               ip link show "${n}" >/dev/null 2>&1 && ip link delete "${n}"
               ip link add link "${v.interface}" name "${n}" type vlan id "${toString v.id}"
-              
-              # We try to bring up the logical VLAN interface. If the master 
-              # interface the logical interface is dependent upon is not up yet we will 
+
+              # We try to bring up the logical VLAN interface. If the master
+              # interface the logical interface is dependent upon is not up yet we will
               # fail to immediately bring up the logical interface. The resulting logical
               # interface will brought up later when the master interface is up.
               ip link set "${n}" up || true
@@ -519,5 +519,8 @@ in
     { # Ensure slave interfaces are brought up
       networking.interfaces = genAttrs slaves (i: {});
     }
+    {
+      networking.networkdUnmanagedInterfaces = concatStringsSep " " (attrNames cfg.interfaces);
+    }
   ];
 }
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 34e270667151..88a30519ffb4 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -80,6 +80,8 @@ in
           # - https://github.com/NixOS/nixpkgs/issues/18962
           # - https://github.com/NixOS/nixpkgs/issues/61629
           matchConfig = mkDefault { Name = "*"; };
+        } // optionalAttrs (cfg.networkdUnmanagedInterfaces != "") {
+          name = "!${cfg.networkdUnmanagedInterfaces}";
         };
       }
       (mkMerge (forEach interfaces (i: {
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 5bf7b0d227f0..29b625dc0857 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -916,6 +916,14 @@ in
       '';
     };
 
+    networking.networkdUnmanagedInterfaces = mkOption {
+      default = ""; # none
+      type = types.separatedString " ";
+      description = ''
+        Whether we should not use netword to managed these interfaces.
+      '';
+    };
+
   };
 
 
