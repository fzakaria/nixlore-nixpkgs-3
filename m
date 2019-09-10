From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.xfce: fix test by enabling sound
Date: Tue, 10 Sep 2019 02:21:52 +0000
Message-ID: <68392.patch.0eb814ea8838@nixpkgs.nixlore.dev>
In-Reply-To: <68392@nixpkgs.nixlore.dev>
References: <68392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68392/commits/0eb814ea883843f53eb2bd1451596231420bf10c
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as f59b4cb8d545d3bb1bd954f9e3267cb7ebec3557
---
 nixos/tests/xfce.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 12d8a050d47b..6e003d514607 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -17,6 +17,8 @@ import ./make-test.nix ({ pkgs, ...} : {
       services.xserver.desktopManager.xfce.enable = true;
 
       environment.systemPackages = [ pkgs.xorg.xmessage ];
+
+      hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
   testScript =
