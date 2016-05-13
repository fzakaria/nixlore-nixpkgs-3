From: "Tobias Geerinckx-Rice" <me@tobias.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: {pkgs -> self}.wine.override
Date: Fri, 13 May 2016 22:49:45 +0000
Message-ID: <15439.patch.0ac2b03d6c32@nixpkgs.nixlore.dev>
In-Reply-To: <15439@nixpkgs.nixlore.dev>
References: <15439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15439/commits/0ac2b03d6c32fffaa74c0c404b4b70b6828e6092
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix infinite recursion when packageOverrides.wine = super.wineStaging.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8de856096bd4..8a3c55fdc32a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16711,8 +16711,8 @@ in
     pulseaudioSupport = config.pulseaudio or stdenv.isLinux;
   };
   wineStable = wine.override { wineRelease = "stable"; };
-  wineUnstable = lowPrio (wine.override { wineRelease = "unstable"; });
-  wineStaging = lowPrio (wine.override { wineRelease = "staging"; });
+  wineUnstable = lowPrio (self.wine.override { wineRelease = "unstable"; });
+  wineStaging = lowPrio (self.wine.override { wineRelease = "staging"; });
 
   winetricks = callPackage ../misc/emulators/wine/winetricks.nix {
     inherit (gnome2) zenity;
