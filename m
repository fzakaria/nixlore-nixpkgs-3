From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installation-cd-graphical: Enable the 'synaptics' touchpad driver
Date: Thu, 24 Dec 2015 16:04:40 +0000
Message-ID: <11936.patch.9ac80c1f15d8@nixpkgs.nixlore.dev>
In-Reply-To: <11936@nixpkgs.nixlore.dev>
References: <11936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11936/commits/9ac80c1f15d86302eaa3707e967b014794931073
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to get touchpad working in the installer on several
laptops. Tested on a Thinkpad X250.
---
 nixos/modules/profiles/graphical.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index 75ac5e41f83e..8ee1628f876c 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -8,6 +8,7 @@
     enable = true;
     displayManager.kdm.enable = true;
     desktopManager.kde4.enable = true;
+    synaptics.enable = true; # for touchpad support on many laptops
   };
 
   environment.systemPackages = [ pkgs.glxinfo ];
