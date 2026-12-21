From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tika: add restrictNetwork option
Date: Mon, 21 Dec 2026 01:10:00 +0000
Message-ID: <605296.patch.effc3f96bd4b@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/effc3f96bd4bcf5c418292f5a78fe54ac29813b2
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/tika.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/search/tika.nix b/nixos/modules/services/search/tika.nix
index f72c2b081f71..94c05144477b 100644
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
@@ -67,6 +68,16 @@ in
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
+          This prevents potentially malicious documents from accessing the network.
+        '';
+      };
     };
   };
 
@@ -93,6 +104,10 @@ in
           DynamicUser = true;
           StateDirectory = "tika";
           CacheDirectory = "tika";
+        }
+        // optionalAttrs cfg.restrictNetwork {
+          IPAddressAllow = "localhost";
+          IPAddressDeny = "any";
         };
     };
 
