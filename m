From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:25:55 +0000
Message-ID: <604805.patch.6446fb492446@nixpkgs.nixlore.dev>
In-Reply-To: <604805@nixpkgs.nixlore.dev>
References: <604805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805/commits/6446fb492446cfbe729e29e7c81de5e760b07665
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapGAppsHook4 renames bin/virt-manager to bin/.virt-manager-wrapped, causing Python's sys.argv[0] and GTK3's prgname / xdg_toplevel.app_id to become .virt-manager-wrapped. KWin 6 Wayland fails to match a leading-dot app_id via StartupWMClass=.virt-manager-wrapped. Setting sys.argv[0] = "virt-manager" restores upstream prgname/app_id/WM_CLASS behavior and removes the obsolete StartupWMClass workaround.
---
 pkgs/by-name/vi/virt-manager/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
index dfceeb89e769..f04488c7dbe0 100644
--- a/pkgs/by-name/vi/virt-manager/package.nix
+++ b/pkgs/by-name/vi/virt-manager/package.nix
@@ -81,12 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    if ! grep -q StartupWMClass= "$out/share/applications/virt-manager.desktop"; then
-        echo "StartupWMClass=.virt-manager-wrapped" >> "$out/share/applications/virt-manager.desktop"
-    else
-        echo "error: upstream desktop file already contains StartupWMClass=, please update Nix expr" >&2
-        exit 1
-    fi
+    # Prevent wrapGAppsHook4's .virt-manager-wrapped rename from leaking into
+    # sys.argv[0] (and therefore GTK's prgname / Wayland app_id / X11 WM_CLASS).
+    substituteInPlace "$out/bin/virt-manager" \
+      --replace-fail "import sys" $'import sys\nsys.argv[0] = "virt-manager"'
   '';
 
   preFixup = ''
