From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] rustdesk-flutter: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:38 +0000
Message-ID: <593662.patch.ce1d2771b3ca@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/ce1d2771b3ca5d662e9f97556d8b3200610a4423
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144138.aOueShyhHjcKu0ZI0UJ9vQGtLXmwGtT57Fa95hl1yDU@z>

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d1fc06b2bb1d..64ecf96d8dd2 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -219,10 +219,16 @@ flutter329.buildFlutterApplication rec {
     cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib \
-    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${addDriverRunpath.driverLink}/lib"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ xdg-user-dirs ])
+  ];
 
   desktopItems = [
     (makeDesktopItem {
