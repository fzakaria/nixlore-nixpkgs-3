From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add usb-load-ehci-first.conf modprobe file (based on gentoo)
Date: Sat, 05 Jul 2014 02:30:41 +0000
Message-ID: <3180.patch.9ca076f21e19@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180/commits/9ca076f21e1936a112b278e0687d7408f415daf4
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/modprobe.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index 7b214cd1e1f5..f3b82646985b 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -81,6 +81,13 @@ with lib;
           '';
         target = "modprobe.d/nixos.conf";
       }
+      { source = pkgs.writeText "modprobe-ehci.conf"
+	  ''
+	    softdep uhci_hcd pre: ehci_hcd
+	    softdep ohci_hcd pre: ehci_hcd
+	  '';
+        target = "modprobe.d/usb-load-ehci-first.conf";
+      }
     ];
 
     environment.systemPackages = [ config.system.sbin.modprobe pkgs.kmod ];
