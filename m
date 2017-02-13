From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove authentication options
Date: Mon, 13 Feb 2017 18:38:17 +0000
Message-ID: <22755.patch.c6c1469a3202@nixpkgs.nixlore.dev>
In-Reply-To: <22755@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755/commits/c6c1469a32022449fb3955df39290d90b882d795
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authentication was deprecated in
[RFC3768](https://www.ietf.org/rfc/rfc3768.txt).
---
 .../networking/keepalived/default.nix         |  8 --------
 .../networking/keepalived/vrrp-options.nix    | 20 -------------------
 2 files changed, 28 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 9f9e3bb1cd84..ae9977f9c913 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -45,11 +45,6 @@ let
           ${concatStringsSep "\n" i.unicastPeers}
         }
 
-        authentication {
-          auth_type ${i.authType}
-          ${optionalString (i.authType == "PASS") "auth_pass \"${i.authPass}\""}
-        }
-
         virtual_ipaddress {
           ${concatMapStringsSep "\n" virtualIpLine i.virtualIps}
         }
@@ -85,9 +80,6 @@ let
     { assertion = i.priority >= 0 && i.priority <= 255;
       message = "services.keepalived.vrrpInstances.${i.name}.priority must be an integer between 0..255.";
     }
-    { assertion = i.authType != "PASS" || (stringLength i.authPass > 0 && stringLength i.authPass <= 8);
-      message = "services.keepalived.vrrpInstances.${i.name}.authPass must be between 1 and 8 characters long.";
-    }
     { assertion = i.vmacInterface == null || i.useVmac;
       message = "services.keepalived.vrrpInstances.${i.name}.vmacInterface has no effect when services.keepalived.vrrpInstances.${i.name}.useVmac is not set.";
     }
diff --git a/nixos/modules/services/networking/keepalived/vrrp-options.nix b/nixos/modules/services/networking/keepalived/vrrp-options.nix
index 8c058b7e7867..e941050c10fa 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-options.nix
@@ -97,26 +97,6 @@ with lib;
       '';
     };
 
-    authType = mkOption {
-      type = types.enum [ "PASS" "AH" ];
-      default = "PASS";
-      description = ''
-        Authentication type:
-
-        PASS - Simple password (suggested)
-        AH - IPSEC (not recommended))
-      '';
-    };
-
-    authPass = mkOption {
-      type = types.string;
-      description = ''
-        Password for accessing vrrpd. Should be the same for all machines. Only
-        the first eight (8) characters are used by keepalived, therefore this
-        option is limited to 8 characters as well.
-      '';
-    };
-
     virtualIps = mkOption {
       type = types.listOf (types.submodule (import ./virtual-ip-options.nix {
         inherit lib;
