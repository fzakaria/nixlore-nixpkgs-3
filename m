From: "Johannes Barthelmes" <jbarthelmes95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Install SDDM when enabling it as a display manager
Date: Sun, 09 Oct 2016 21:18:37 +0000
Message-ID: <19404.patch.3fa60cb7b53c@nixpkgs.nixlore.dev>
In-Reply-To: <19404@nixpkgs.nixlore.dev>
References: <19404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19404/commits/3fa60cb7b53c40fe957fd9619f97920e79572bfc
X-GitHub-Login: jbarthelmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM was not installed when it was enabled as a display manager. This resulted in an empty text mode screen when display-manager.service was started.
---
 nixos/modules/services/x11/display-managers/sddm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index c79893e77aa6..ba609d2edc55 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -251,6 +251,7 @@ in
     };
 
     environment.etc."sddm.conf".source = cfgFile;
+    environment.systemPackages = [ pkgs.sddm ];
 
     users.extraGroups.sddm.gid = config.ids.gids.sddm;
 
