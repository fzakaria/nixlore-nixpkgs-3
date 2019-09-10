From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.plasma5: fix test by enabling sound
Date: Tue, 10 Sep 2019 02:21:53 +0000
Message-ID: <68392.patch.bbcc947c46f8@nixpkgs.nixlore.dev>
In-Reply-To: <68392@nixpkgs.nixlore.dev>
References: <68392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68392/commits/bbcc947c46f88d419f6563d646bc7dd805b3f14c
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as f59b4cb8d545d3bb1bd954f9e3267cb7ebec3557
---
 nixos/tests/plasma5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index 788c8719c8d2..88d4ff334369 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -30,6 +30,7 @@ import ./make-test.nix ({ pkgs, ...} :
       enable = true;
       user = "alice";
     };
+    hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     virtualisation.memorySize = 1024;
     environment.systemPackages = [ sddm_theme ];
   };
