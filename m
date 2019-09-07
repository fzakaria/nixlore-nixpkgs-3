From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: use libinput over synaptics
Date: Sat, 07 Sep 2019 00:36:58 +0000
Message-ID: <68237.patch.b5a8ee1d0f96@nixpkgs.nixlore.dev>
In-Reply-To: <68237@nixpkgs.nixlore.dev>
References: <68237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68237/commits/b5a8ee1d0f96d631481a9fcd4377ee40b5f15dcd
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/installer/cd-dvd/installation-cd-graphical-kde.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
index 2536ba73a1de..95bb49990ddb 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
@@ -15,7 +15,7 @@ with lib;
     };
 
     # Enable touchpad support for many laptops.
-    synaptics.enable = true;
+    libinput.enable = true;
   };
 
   environment.systemPackages = with pkgs; [
