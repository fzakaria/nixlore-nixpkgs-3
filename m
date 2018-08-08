From: "Deven Lahoti" <deven.lahoti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sddm: add `/share/sddm/themes` to `environment.pathsToLink`
Date: Wed, 08 Aug 2018 00:46:19 +0000
Message-ID: <44649.patch.414e6de41a4c@nixpkgs.nixlore.dev>
In-Reply-To: <44649@nixpkgs.nixlore.dev>
References: <44649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44649/commits/414e6de41a4cc28ea28ddbe70d42969d78c6bd95
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, there are no SDDM themes available in the directory configured in `sddm.conf`.
---
 nixos/modules/services/x11/display-managers/sddm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 1b3478039327..2b03ed81b5ed 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -265,6 +265,7 @@ in
     };
 
     environment.etc."sddm.conf".source = cfgFile;
+    environment.pathsToLink = [ "/share/sddm/themes" ];
 
     users.groups.sddm.gid = config.ids.gids.sddm;
 
