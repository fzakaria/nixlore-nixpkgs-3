From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] mate: add icon themes
Date: Thu, 31 Aug 2017 03:32:54 +0000
Message-ID: <28781.patch.56345c0ee4e7@nixpkgs.nixlore.dev>
In-Reply-To: <28781@nixpkgs.nixlore.dev>
References: <28781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28781/commits/56345c0ee4e725af4fa5252ecb839ca1ec7b407b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/mate.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index 239cd772fc2f..1230d9cf534d 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -60,7 +60,10 @@ in
       '';
     };
 
-    environment.systemPackages =
+    environment.systemPackages = [
+      pkgs.hicolor_icon_theme
+      pkgs.mate.mate-icon-theme
+    ]  ++
       pkgs.mate.basePackages ++
       (removePackagesByName
         pkgs.mate.extraPackages
@@ -73,7 +76,7 @@ in
 
     services.gnome3.gnome-keyring.enable = true;
 
-    environment.pathsToLink = [ "/share" ];    
+    environment.pathsToLink = [ "/share" ];
   };
 
 }
