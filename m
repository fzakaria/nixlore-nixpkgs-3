From: "Jyun-Yan You" <jyyou.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnissa-horizon-client: fix VDPCONNECT_FAILURE in a Wayland environment
Date: Sun, 20 Dec 2026 13:57:20 +0000
Message-ID: <605070.patch.11bfe6058021@nixpkgs.nixlore.dev>
In-Reply-To: <605070@nixpkgs.nixlore.dev>
References: <605070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605070/commits/11bfe605802136d1bd3a79824813689e6fdfe266
X-GitHub-Login: crabtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by a segmentation fault in horizon-protocol, and setting
EGL_PLATFORM=x11 fixes it.

Reference: https://aur.archlinux.org/packages/omnissa-horizon-client#comment-1093719
---
 pkgs/by-name/om/omnissa-horizon-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 5e1e4ebc0fba..4a28d4c27bdd 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -64,6 +64,7 @@ let
     makeWrapper "$out/${path}/${name}" "$out/bin/${name}_wrapper" \
     --set GTK_THEME Adwaita \
     --set FONTCONFIG_FILE "${fontconfigFile}" \
+    --set EGL_PLATFORM x11 \
     --suffix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
     --suffix LD_LIBRARY_PATH : "$out/lib/omnissa/horizon/crtbora:$out/lib/omnissa"
   '';
