From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: support widevine on aarch64-linux
Date: Thu, 31 Dec 2026 19:58:32 +0000
Message-ID: <609933.patch.0c09941e1353@nixpkgs.nixlore.dev>
In-Reply-To: <609933@nixpkgs.nixlore.dev>
References: <609933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609933/commits/0c09941e135326479792a825bbc719d989ade671
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qutebrowser/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 522101ade377..db69b8f6f74b 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -150,7 +150,7 @@ python3.pkgs.buildPythonApplication {
           --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
           --set-default QSG_RHI_BACKEND vulkan
         ''}
-        ${lib.optionalString enableWideVine ''--add-flags "--qt-flag widevine-path=${widevine-cdm}/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"''}
+        ${lib.optionalString enableWideVine ''--add-flags "--qt-flag widevine-path=${widevine-cdm}/gmp-widevinecdm/system-installed/libwidevinecdm.so"''}
         --set QTWEBENGINE_RESOURCES_PATH "${resourcesPath}"
       )
     '';
@@ -161,7 +161,11 @@ python3.pkgs.buildPythonApplication {
     description = "Keyboard-focused browser with a minimal GUI";
     license = lib.licenses.gpl3Plus;
     mainProgram = "qutebrowser";
-    platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
+    platforms =
+      if enableWideVine then
+        lib.intersectLists widevine-cdm.meta.platforms qt6Packages.qtwebengine.meta.platforms
+      else
+        qt6Packages.qtwebengine.meta.platforms;
     maintainers = with lib.maintainers; [
       rnhmjoj
       dotlambda
