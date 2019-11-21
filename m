From: "IDF31" <idf31@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qt5: use correct qtstyleplugins attribute
Date: Thu, 21 Nov 2019 14:44:36 +0000
Message-ID: <73868.patch.61cd421c75f9@nixpkgs.nixlore.dev>
In-Reply-To: <73868@nixpkgs.nixlore.dev>
References: <73868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73868/commits/61cd421c75f9d15a4094bd0a921d93f53c36ccb2
X-GitHub-Login: ardek66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
index 7de1c0f5d557..d9dec74f1552 100644
--- a/nixos/modules/config/qt5.nix
+++ b/nixos/modules/config/qt5.nix
@@ -10,7 +10,7 @@ let
   isQtStyle = cfg.platformTheme == "gtk2" && cfg.style != "adwaita";
 
   packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
-    else if isQtStyle then [ pkgs.qtstyleplugins ]
+    else if isQtStyle then [ pkgs.libsForQt5.qtstyleplugins ]
     else throw "`qt5.platformTheme` ${cfg.platformTheme} and `qt5.style` ${cfg.style} are not compatible.";
 
 in
