From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos: fix renaming warning in KDE closure
Date: Thu, 02 Mar 2017 13:15:40 +0000
Message-ID: <23388.patch.7755fcd54390@nixpkgs.nixlore.dev>
In-Reply-To: <23388@nixpkgs.nixlore.dev>
References: <23388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23388/commits/7755fcd5439093e37d028a44ef809fb0421dc3c5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index face44b94e2a..8a5b41ca3bb3 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -327,7 +327,7 @@ in rec {
     kde = makeClosure ({ pkgs, ... }:
       { services.xserver.enable = true;
         services.xserver.displayManager.sddm.enable = true;
-        services.xserver.desktopManager.kde5.enable = true;
+        services.xserver.desktopManager.plasma5.enable = true;
       });
 
     xfce = makeClosure ({ pkgs, ... }:
