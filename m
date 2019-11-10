From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add libva as a dependency, otherwise steam doesn't start anymore
Date: Sun, 10 Nov 2019 13:10:38 +0000
Message-ID: <73157.patch.9aa511ac2ab6@nixpkgs.nixlore.dev>
In-Reply-To: <73157@nixpkgs.nixlore.dev>
References: <73157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73157/commits/9aa511ac2ab6649df06e093eec4240553f308bb3
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index b2bca7ca7b97..832ef0370bf6 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -20,6 +20,7 @@ let
       # https://github.com/ValveSoftware/steam-for-linux/issues/5909 is resolved
       lsb-release
       # Errors in output without those
+      libva
       pciutils
       python2
       # Games' dependencies
@@ -75,6 +76,7 @@ in buildFHSUserEnv rec {
     xorg.libX11
     xorg.libXfixes
     libGL
+    libva
 
     # Not formally in runtime but needed by some games
     at-spi2-atk
