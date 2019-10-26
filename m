From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd.network.dhcpNetworks: init nixos option
Date: Sat, 26 Oct 2019 20:02:29 +0000
Message-ID: <72044.patch.af3cefbb55d8@nixpkgs.nixlore.dev>
In-Reply-To: <72044@nixpkgs.nixlore.dev>
References: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044/commits/af3cefbb55d8b239c9ea0c11df0c96d24d432dc5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this configures common physical interfaces (en*, wl*) with dhcp
---
 nixos/modules/system/boot/networkd.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index f2060e21509c..f365ead2a5f7 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -890,6 +890,14 @@ in
       '';
     };
 
+    systemd.network.dhcpNetworks = mkOption {
+      default = [ "en*" "wl*" ];
+      type = types.listOf types.str;
+      description = ''
+        List of interface names (wildcards), for whit to enable DHCP.
+      '';
+    };
+
     systemd.network.links = mkOption {
       default = {};
       type = with types; attrsOf (submodule [ { options = linkOptions; } ]);
@@ -959,5 +967,14 @@ in
     };
 
     services.resolved.enable = mkDefault true;
+
+    systemd.network.networks = listToAttrs
+      (map
+        (name: nameValuePair
+          "10-dhcp-${(replaceStrings ["*"] ["+"] name)}" {
+            matchConfig.Name = name;
+            DHCP = "yes";
+          })
+        config.systemd.network.dhcpNetworks);
   };
 }
