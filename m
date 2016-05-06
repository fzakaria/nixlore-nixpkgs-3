From: "Wei Tang" <hi@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] input-method module: use xim for GTK Fcitx
Date: Fri, 06 May 2016 00:15:18 +0000
Message-ID: <15254.patch.54a1ae305f93@nixpkgs.nixlore.dev>
In-Reply-To: <15254@nixpkgs.nixlore.dev>
References: <15254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15254/commits/54a1ae305f93556c573ab3fe737cfcbcee939582
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/fcitx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/fcitx.nix b/nixos/modules/i18n/input-method/fcitx.nix
index 8e31743504f1..6e91a9a3e0a9 100644
--- a/nixos/modules/i18n/input-method/fcitx.nix
+++ b/nixos/modules/i18n/input-method/fcitx.nix
@@ -35,7 +35,7 @@ in
     environment.systemPackages = [ fcitxPackage ];
 
     environment.variables = {
-      GTK_IM_MODULE = "fcitx";
+      GTK_IM_MODULE = "xim";
       QT_IM_MODULE  = "fcitx";
       XMODIFIERS    = "@im=fcitx";
     };
