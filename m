From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tika: add restrictNetwork option
Date: Mon, 21 Dec 2026 01:10:00 +0000
Message-ID: <605296.patch.42a2dbd1915d@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/42a2dbd1915d3de04e1099a33ade45f0bdb8131c
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/tika.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/search/tika.nix b/nixos/modules/services/search/tika.nix
index f72c2b081f71..37b3b61a3dfb 100644
--- a/nixos/modules/services/search/tika.nix
+++ b/nixos/modules/services/search/tika.nix
@@ -14,6 +14,7 @@ let
     mkOption
     mkPackageOption
     getExe
+    optionalAttrs
     types
     ;
 in
@@ -67,6 +68,19 @@ in
           This adds `services.tika.port` to `networking.firewall.allowedTCPPorts`.
         '';
       };
+
+      restrictNetwork = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Restrict the service to loopback network access only.
+
+          Prevents malicious documents from accessing the network
+          while keeping the API reachable from localhost.
+
+          Keep disabled when wanting Tika & its dependencies to access the network for downloading files or other purposes.
+        '';
+      };
     };
   };
 
@@ -93,6 +107,10 @@ in
           DynamicUser = true;
           StateDirectory = "tika";
           CacheDirectory = "tika";
+        }
+        // optionalAttrs cfg.restrictNetwork {
+          IPAddressAllow = "localhost";
+          IPAddressDeny = "any";
         };
     };
 
