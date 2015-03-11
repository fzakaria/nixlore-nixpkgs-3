From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ibus: Enable XIM support.
Date: Wed, 11 Mar 2015 21:10:57 +0000
Message-ID: <6765.patch.59da79c733f1@nixpkgs.nixlore.dev>
In-Reply-To: <6765@nixpkgs.nixlore.dev>
References: <6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6765/commits/59da79c733f1b97ffc51f8863c96e9ef1c7751d0
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows firefox to use ibus.
---
 nixos/modules/programs/ibus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ibus.nix b/nixos/modules/programs/ibus.nix
index c9447878993c..ee3a734db71f 100644
--- a/nixos/modules/programs/ibus.nix
+++ b/nixos/modules/programs/ibus.nix
@@ -46,6 +46,6 @@ in
         IBUS_COMPONENT_PATH = "${env}/share/ibus/component";
       };
 
-    services.xserver.displayManager.sessionCommands = "${pkgs.ibus}/bin/ibus-daemon -d -t none";
+    services.xserver.displayManager.sessionCommands = "${pkgs.ibus}/bin/ibus-daemon --daemonize --xim --cache=none";
   };
 }
