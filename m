From: "DavHau" <42246742+DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: add missing gnutls dependency
Date: Mon, 11 Nov 2019 11:26:07 +0000
Message-ID: <73214.patch.b5f9f703ba5a@nixpkgs.nixlore.dev>
In-Reply-To: <73214@nixpkgs.nixlore.dev>
References: <73214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73214/commits/b5f9f703ba5a46fd0f9e2642b4b592820fb6e6a2
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #73205. Login with the battle.net client didn't work because gnutls was missing.
---
 pkgs/applications/misc/lutris/chrootenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
index 16bf65262cc3..a53f45fad820 100644
--- a/pkgs/applications/misc/lutris/chrootenv.nix
+++ b/pkgs/applications/misc/lutris/chrootenv.nix
@@ -97,7 +97,7 @@ in buildFHSUserEnv {
     libcap libtiff libva libgphoto2 libxslt libtxc_dxtn libsndfile giflib zlib glib
     alsaLib zziplib bash dbus keyutils zip cabextract freetype unzip coreutils
     readline gcc SDL SDL2 curl graphite2 gtk2 gtk3 udev ncurses wayland libglvnd
-    vulkan-loader xdg_utils sqlite
+    vulkan-loader xdg_utils sqlite gnutls
 
     # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
 
