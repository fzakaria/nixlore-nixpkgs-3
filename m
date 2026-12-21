From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/gotenberg: add restrictNetwork option
Date: Mon, 21 Dec 2026 01:09:59 +0000
Message-ID: <605296.patch.de094c8b49df@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296/commits/de094c8b49df67119d1dc214efc1a95ef5f6bb18
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gotenberg.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index bdc24bf13291..699811f3162d 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -255,6 +255,16 @@ in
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
+          This prevents potentially malicious documents from accessing the network.
+        '';
+      };
     };
   };
 
@@ -333,6 +343,10 @@ in
 
         UMask = "0077";
       }
+      // optionalAttrs cfg.restrictNetwork {
+        IPAddressAllow = "localhost";
+        IPAddressDeny = "any";
+      }
       // optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
     };
   };
