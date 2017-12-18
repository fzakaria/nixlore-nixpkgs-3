From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce: SVG icon support in xfce4-panel, fixes #18536
Date: Mon, 18 Dec 2017 01:10:30 +0000
Message-ID: <32787.patch.209cbf9fc7e7@nixpkgs.nixlore.dev>
In-Reply-To: <32787@nixpkgs.nixlore.dev>
References: <32787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32787/commits/209cbf9fc7e7d70d254abf457f154a934201f420
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to Yuriy Pitomets, Jonathan Curran, and David Kleuker.
---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 9c42dc8781b9..8c108bfddc63 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -124,6 +124,9 @@ in
       [ "/share/xfce4" "/share/themes" "/share/mime" "/share/desktop-directories" "/share/gtksourceview-2.0" ];
 
     environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.xfce.gvfs}/lib/gio/modules" ];
+    environment.variables.GDK_PIXBUF_MODULE_FILE = [
+      "$(echo ${pkgs.librsvg.out}/lib/gdk-pixbuf-*/*/loaders.cache)"
+    ];
 
     # Enable helpful DBus services.
     services.udisks2.enable = true;
