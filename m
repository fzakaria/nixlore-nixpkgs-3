From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.xfce4-14: fix test by enabling sound
Date: Tue, 10 Sep 2019 02:21:51 +0000
Message-ID: <68392.patch.17877eaa6824@nixpkgs.nixlore.dev>
In-Reply-To: <68392@nixpkgs.nixlore.dev>
References: <68392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68392/commits/17877eaa682407e613429e97cbf28f0297fb2e7d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as f59b4cb8d545d3bb1bd954f9e3267cb7ebec3557
---
 nixos/tests/xfce4-14.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/xfce4-14.nix b/nixos/tests/xfce4-14.nix
index d9b10aabaa1f..9dfedc6fbb97 100644
--- a/nixos/tests/xfce4-14.nix
+++ b/nixos/tests/xfce4-14.nix
@@ -12,6 +12,8 @@ import ./make-test.nix ({ pkgs, ...} : {
       services.xserver.displayManager.auto.user = "alice";
 
       services.xserver.desktopManager.xfce4-14.enable = true;
+
+      hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
   testScript =
