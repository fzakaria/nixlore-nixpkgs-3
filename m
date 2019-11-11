From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profiles/graphical.nix: Drop systemWide pulseaudio in iso
Date: Mon, 11 Nov 2019 16:10:35 +0000
Message-ID: <73232.patch.4403cd16f91e@nixpkgs.nixlore.dev>
In-Reply-To: <73232@nixpkgs.nixlore.dev>
References: <73232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73232/commits/4403cd16f91e6ce9eee65f7ed0ab72ce5a81ba0f
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not needed since #66338 and should have been done earlier.

This is based on a follow-up on #56167.
---
 nixos/modules/profiles/graphical.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index 649f5564ac61..ac3c228b3c65 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -16,7 +16,6 @@
 
   # Enable sound in virtualbox appliances.
   hardware.pulseaudio.enable = true;
-  hardware.pulseaudio.systemWide = true; # Needed since we run plasma as root.
 
   environment.systemPackages = [ pkgs.glxinfo pkgs.firefox ];
 }
