From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.xfce: bump memorySize
Date: Tue, 10 Sep 2019 02:21:54 +0000
Message-ID: <68392.patch.baf36d9afa08@nixpkgs.nixlore.dev>
In-Reply-To: <68392@nixpkgs.nixlore.dev>
References: <68392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68392/commits/baf36d9afa08c7ba4187fc4507786fd372b7a781
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xfce.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 6e003d514607..6cb4fae2021f 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -19,6 +19,8 @@ import ./make-test.nix ({ pkgs, ...} : {
       environment.systemPackages = [ pkgs.xorg.xmessage ];
 
       hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
+
+      virtualisation.memorySize = 1024;
     };
 
   testScript =
