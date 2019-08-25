From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] environment.etc change type: tlp.nix
Date: Sun, 25 Aug 2019 18:40:46 +0000
Message-ID: <67458.patch.74b827834221@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/74b827834221307b38c3618728beff7653c812ae
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tlp.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 092ff051a042..23bba52d5cc5 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -103,13 +103,10 @@ in
 
     services.udev.packages = [ tlp ];
 
-    environment.etc = [{ source = confFile;
-                         target = "default/tlp";
-                       }
-                      ] ++ optional enableRDW {
-                        source = "${tlp}/etc/NetworkManager/dispatcher.d/99tlp-rdw-nm";
-                        target = "NetworkManager/dispatcher.d/99tlp-rdw-nm";
-                      };
+    environment.etc = {
+      "default/tlp".source = confFile;
+      "NetworkManager/dispatcher.d/99tlp-rdw-nm" = mkIf enableRDW "${tlp}/etc/NetworkManager/dispatcher.d/99tlp-rdw-nm";
+    };
 
     environment.systemPackages = [ tlp ];
 
