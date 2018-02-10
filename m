From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/55] vms module: add bridge
Date: Sat, 10 Feb 2018 22:14:57 +0000
Message-ID: <34823.patch.19d05ee243b2@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/19d05ee243b26dfacc9648b125d3ec4836a5335f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 7987d1cc269a..9d7bc81f223c 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -214,7 +214,7 @@ in
       default = "fd1d:fbcd:2a87:1::";
     };
     ip6.prefixLength = mkOption {
-      type = types.str;
+      type = types.int;
       description = "IPv6 prefix length for the VM bridge";
       default = 48;
     };
@@ -296,7 +296,17 @@ in
       mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines //
       mapAttrs' (name: _: nameValuePair "vm-${name}-console" (consoleUnit name)) cfg.machines;
 
+    networking.bridges."${cfg.bridge}" = {
+      interfaces = mapAttrsToList (name: _: "vm-${name}") cfg.machines;
+    };
+
+    # TODO: generate the taps from here?
     networking.interfaces =
-      mapAttrs' (name: _: nameValuePair "vm-${name}" { useDHCP = false; }) cfg.machines;
+      mapAttrs' (name: _: nameValuePair "vm-${name}" { useDHCP = false; }) cfg.machines //
+      { "${cfg.bridge}" = {
+          ip4 = [ cfg.ip4 ];
+          ip6 = [ cfg.ip6 ];
+        };
+      };
   };
 }
