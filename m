From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] retroarch-bare: add libretro-database to the wrapper
Date: Tue, 29 Dec 2026 20:24:06 +0000
Message-ID: <609091.patch.5507c3d16170@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/5507c3d161700613f8d409f871f33dff5164479d
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/re/retroarch-bare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 87a2ea1dbb7a..21627e76c92a 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -41,6 +41,7 @@
   # wrapper deps
   libretro,
   libretro-core-info,
+  libretro-database,
   retroarch-assets,
   retroarch-bare,
   retroarch-joypad-autoconfig,
@@ -174,6 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
           ;
         settings = {
           assets_directory = "${retroarch-assets}/share/retroarch/assets";
+          content_database_path = "${libretro-database}/share/libretro/database/rdb";
           joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
           libretro_info_path = "${libretro-core-info}/share/retroarch/cores";
         }
