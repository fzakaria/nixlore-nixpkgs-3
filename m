From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] cupsd.nix: Clean up environment.etc
Date: Sat, 17 Jan 2015 10:39:15 +0000
Message-ID: <5811.patch.eb375fdec35d@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/eb375fdec35dd998c5ef42bd0572247f2efce15e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc6c8b97146660019e779d915470c03e5c40aac4)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/services/printing/cupsd.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 3a9524d7c378..190be6b9830f 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -164,17 +164,9 @@ in
 
     environment.variables.CUPS_SERVERROOT = "/etc/cups";
 
-    environment.etc = [
-      { source = pkgs.writeText "client.conf" cfg.clientConf;
-        target = "cups/client.conf";
-      }
-      { source = pkgs.writeText "cups-files.conf" cfg.cupsFilesConf;
-        target = "cups/cups-files.conf";
-      }
-      { source = pkgs.writeText "cupsd.conf" cfg.cupsdConf;
-        target = "cups/cupsd.conf";
-      }
-    ];
+    environment.etc."cups/client.conf".text = cfg.clientConf;
+    environment.etc."cups/cups-files.conf".text = cfg.cupsFilesConf;
+    environment.etc."cups/cupsd.conf".text = cfg.cupsdConf;
 
     services.dbus.packages = [ cups ];
 
