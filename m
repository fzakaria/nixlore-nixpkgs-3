From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee service: Fix pmMethod bbswitch check
Date: Mon, 20 Feb 2017 09:47:05 +0000
Message-ID: <23014.patch.5abca15f2119@nixpkgs.nixlore.dev>
In-Reply-To: <23014@nixpkgs.nixlore.dev>
References: <23014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23014/commits/5abca15f2119077dcfb0253d196b32bf37d6c322
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made useBbswitch work when pmMethod is "auto" and removed invalid pmMethod option "nouveau".
---
 nixos/modules/hardware/video/bumblebee.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index 3967137fcf8b..2278c7b40611 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -13,7 +13,7 @@ let
     useDisplayDevice = cfg.connectDisplay;
   };
 
-  useBbswitch = cfg.pmMethod == "bbswitch";
+  useBbswitch = cfg.pmMethod == "bbswitch" || cfg.pmMethod == "auto" && useNvidia;
 
   primus = pkgs.primus.override {
     inherit useNvidia;
@@ -65,7 +65,7 @@ in
 
       pmMethod = mkOption {
         default = "auto";
-        type = types.enum [ "auto" "bbswitch" "nouveau" "switcheroo" "none" ];
+        type = types.enum [ "auto" "bbswitch" "switcheroo" "none" ];
         description = ''
           Set preferred power management method for unused card.
         '';
