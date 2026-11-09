From: "SJ-Fang23" <144699379+SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wechat-uos: wrap WeChatAppEx unconditionally
Date: Mon, 09 Nov 2026 14:18:12 +0000
Message-ID: <585494.patch.368b9b42210c@nixpkgs.nixlore.dev>
In-Reply-To: <585494@nixpkgs.nixlore.dev>
References: <585494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494/commits/368b9b42210cd7776d34f29ff030d672ccb33432
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109141812.FQczIbNyNX30MFgc7xWI5Rd0gkG7TR8WSipMBIaoFNI@z>

Assisted-by: omp deepseek/deepseek-flash
---
 pkgs/by-name/we/wechat-uos/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index d408657efa86..cb460c7fead8 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -194,15 +194,13 @@ let
 
       postInstall = ''
         appEx="$out/opt/apps/com.tencent.wechat/files/RadiumWMPF/runtime/WeChatAppEx"
-        if [ -e "$appEx" ]; then
-          wrapProgramShell "$appEx" \
-            --run '
-              if [ -n "''${NIXOS_OZONE_WL:-}" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
-                export GDK_BACKEND=wayland
-                set -- --ozone-platform=wayland "$@"
-              fi
-            '
-        fi
+        wrapProgramShell "$appEx" \
+          --run '
+            if [ -n "''${NIXOS_OZONE_WL:-}" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
+              export GDK_BACKEND=wayland
+              set -- --ozone-platform=wayland "$@"
+            fi
+          '
       '';
 
       meta = {
