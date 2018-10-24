From: "Izorkin" <Izorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: enable extra configuration to the [Service] section
Date: Wed, 24 Oct 2018 18:19:33 +0000
Message-ID: <49069.patch.486d7cb559b7@nixpkgs.nixlore.dev>
In-Reply-To: <49069@nixpkgs.nixlore.dev>
References: <49069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49069/commits/486d7cb559b79e1622f260f286f3af1f06567dd8
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-unit-options.nix | 13 +++++++++++++
 nixos/modules/system/boot/systemd.nix              |  1 +
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 5f2bec5c34ae..22aee943025b 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -354,6 +354,19 @@ in rec {
       apply = v: if isList v then v else [ v ];
     };
 
+    extraConfigService = mkOption {
+      type = types.lines;
+      default = "";
+      example = ''
+        PrivateTmp=true
+        LimitMEMLOCK=infinity
+        LimitNOFILE=65535
+      '';
+      description = ''
+        Extra configuration to add to the [Service] section.
+      '';
+    };
+
   };
 
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a1412bc32904..9a5c143b5659 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -327,6 +327,7 @@ let
           '' else ""}
           ${optionalString (!def.stopIfChanged) "X-StopIfChanged=false"}
           ${attrsToSection def.serviceConfig}
+          ${optionalString (def.extraConfigService != null) def.extraConfigService}
         '';
     };
 
