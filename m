From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/gotenberg: add restrictNetwork option
Date: Mon, 21 Dec 2026 01:09:59 +0000
Message-ID: <605296.patch.8d6319993faf@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/8d6319993faffc59a356fcbf7eee546500cce854
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gotenberg.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index bdc24bf13291..766eda495b92 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -255,6 +255,19 @@ in
         default = [ ];
         description = "Any extra command-line flags to pass to the Gotenberg service.";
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
+          Keep disabled when wanting Gotenberg & its dependencies to access the network for downloading files or other purposes.
+        '';
+      };
     };
   };
 
@@ -333,6 +346,10 @@ in
 
         UMask = "0077";
       }
+      // optionalAttrs cfg.restrictNetwork {
+        IPAddressAllow = "localhost";
+        IPAddressDeny = "any";
+      }
       // optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
     };
   };
