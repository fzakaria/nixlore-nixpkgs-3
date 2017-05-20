From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx service: add QT_PLUGIN_PATH to env
Date: Sat, 20 May 2017 22:47:54 +0000
Message-ID: <25951.patch.b9aab57833a0@nixpkgs.nixlore.dev>
In-Reply-To: <25951@nixpkgs.nixlore.dev>
References: <25951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25951/commits/b9aab57833a032b1ed5efe79f5e111e3b12f978a
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #25285 removed the auto-detection of qt plugins from NIX_PROFILE,
explicitly declaring QT_PLUGIN_PATH in the module solve the problem
---
 nixos/modules/i18n/input-method/fcitx.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/i18n/input-method/fcitx.nix b/nixos/modules/i18n/input-method/fcitx.nix
index 440f13b41522..5f4b280e2cb5 100644
--- a/nixos/modules/i18n/input-method/fcitx.nix
+++ b/nixos/modules/i18n/input-method/fcitx.nix
@@ -34,10 +34,12 @@ in
     i18n.inputMethod.package = fcitxPackage;
 
     environment.variables = {
-      GTK_IM_MODULE = "fcitx";
-      QT_IM_MODULE  = "fcitx";
-      XMODIFIERS    = "@im=fcitx";
+      GTK_IM_MODULE  = "fcitx";
+      QT_IM_MODULE   = "fcitx";
+      XMODIFIERS     = "@im=fcitx";
+      QT_PLUGIN_PATH = "${fcitxPackage}/lib/qt5/plugins";
     };
+
     services.xserver.displayManager.sessionCommands = "${fcitxPackage}/bin/fcitx";
   };
 }
