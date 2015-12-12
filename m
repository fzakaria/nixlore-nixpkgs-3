From: "JC Brand" <jc@opkode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clamav: Fixed indentation.
Date: Sat, 12 Dec 2015 18:05:30 +0000
Message-ID: <11661.patch.36e1e3a8a692@nixpkgs.nixlore.dev>
In-Reply-To: <11661@nixpkgs.nixlore.dev>
References: <11661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11661/commits/36e1e3a8a692e414e02cc08322476f921429dc23
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 52 +++++++++++-----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a4d54301fc17..583fadb9d10a 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -13,27 +13,27 @@ in
 
     services.clamav = {
       updater = {
-	enable = mkOption {
-	  default = false;
-	  description = ''
-	    Whether to enable automatic ClamAV virus definitions database updates.
-	  '';
-	};
+        enable = mkOption {
+        default = false;
+        description = ''
+            Whether to enable automatic ClamAV virus definitions database updates.
+          '';
+        };
 
-	frequency = mkOption {
-	  default = 12;
-	  description = ''
-	    Number of database checks per day.
-	  '';
-	};
+        frequency = mkOption {
+          default = 12;
+          description = ''
+            Number of database checks per day.
+          '';
+        };
 
-	config = mkOption {
-	  default = "";
-	  description = ''
-	    Extra configuration for freshclam. Contents will be added verbatim to the
-	    configuration file.
-	  '';
-	};
+        config = mkOption {
+          default = "";
+          description = ''
+            Extra configuration for freshclam. Contents will be added verbatim to the
+            configuration file.
+          '';
+        };
       };
     };
   };
@@ -63,15 +63,15 @@ in
 
     jobs = {
       clamav_updater = {
-	name = "clamav-updater";
-          startOn = "started network-interfaces";
-          stopOn = "stopping network-interfaces";
+	      name = "clamav-updater";
+        startOn = "started network-interfaces";
+        stopOn = "stopping network-interfaces";
 
-          preStart = ''
-            mkdir -m 0755 -p ${stateDir}
-            chown ${clamavUser}:${clamavGroup} ${stateDir}
+        preStart = ''
+          mkdir -m 0755 -p ${stateDir}
+          chown ${clamavUser}:${clamavGroup} ${stateDir}
           '';
-          exec = "${pkgs.clamav}/bin/freshclam --daemon --config-file=${pkgs.writeText "freshclam.conf" cfg.updater.config}";
+        exec = "${pkgs.clamav}/bin/freshclam --daemon --config-file=${pkgs.writeText "freshclam.conf" cfg.updater.config}";
       }; 
     };
 
