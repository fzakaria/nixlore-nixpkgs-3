From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam-hardware: fix uinput udev rule
Date: Wed, 21 Nov 2018 23:58:47 +0000
Message-ID: <50901.patch.fca4c92d9530@nixpkgs.nixlore.dev>
In-Reply-To: <50901@nixpkgs.nixlore.dev>
References: <50901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50901/commits/fca4c92d95307e0919516ad06b5cfe369f649488
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/steam-hardware.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
index 378aeffe71b5..508756e4d89b 100644
--- a/nixos/modules/hardware/steam-hardware.nix
+++ b/nixos/modules/hardware/steam-hardware.nix
@@ -21,5 +21,9 @@ in
     services.udev.packages = [
       pkgs.steamPackages.steam
     ];
+
+    services.udev.extraRules = ''
+      KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
+    '';
   };
 }
