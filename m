From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/80] more no x libs
Date: Thu, 23 May 2019 20:55:07 +0000
Message-ID: <61972.patch.ce7720e46aa0@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/ce7720e46aa035cb931acd925fa8d78a1d43d236
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index b325c4146255..62e70b09a2ae 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -41,7 +41,7 @@ with lib;
       networkmanager-iodine = super.networkmanager-iodine.override { withGnome = false; };
       pinentry = super.pinentry_ncurses;
       gobjectIntrospection = super.gobjectIntrospection.override { x11Support = false; };
-      w3m = super.w3m.override { graphicsSupport = false; };
+      w3m = super.w3m.override { graphicsSupport = false; x11Support = false; };
     }));
   };
 }
