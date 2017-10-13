From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desktop-managers: Fix unsupported attribute 'xcfg'
Date: Fri, 13 Oct 2017 04:14:34 +0000
Message-ID: <30380.patch.408a87030110@nixpkgs.nixlore.dev>
In-Reply-To: <30380@nixpkgs.nixlore.dev>
References: <30380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30380/commits/408a8703011047e4013bc99146586f22afc16c65
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 6509a8a16c98..f435e85f6b83 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -109,5 +109,5 @@ in
 
   };
 
-  xcfg.displayManager.session = cfg.session.list;
+  config.services.xserver.displayManager.session = cfg.session.list;
 }
