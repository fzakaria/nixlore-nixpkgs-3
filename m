From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/80] Make w3m build without graphics when noXLibs is set
Date: Thu, 23 May 2019 20:55:06 +0000
Message-ID: <61972.patch.6457bfcefe9c@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/6457bfcefe9ccf272f8b247e2e1931dd51aea23d
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index b5533370ac43..b325c4146255 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -41,6 +41,7 @@ with lib;
       networkmanager-iodine = super.networkmanager-iodine.override { withGnome = false; };
       pinentry = super.pinentry_ncurses;
       gobjectIntrospection = super.gobjectIntrospection.override { x11Support = false; };
+      w3m = super.w3m.override { graphicsSupport = false; };
     }));
   };
 }
