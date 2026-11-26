From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] bluebubbles: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:27 +0000
Message-ID: <593662.patch.654bec4c79f7@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/654bec4c79f7bec2929e65356bcd9e03b5cc55cd
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144127.UjAJlxY9X2zk3LvMeOzSKaTrExYrf-vnoWJ7SupqjNA@z>

---
 pkgs/by-name/bl/bluebubbles/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index c83423650a0d..88a601023d1a 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -79,9 +79,12 @@ flutter344.buildFlutterApplication rec {
     install -Dm0644 flatpak/icon/128x128.png $out/share/icons/hicolor/128x128/apps/bluebubbles.png
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/bluebubbles/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/bluebubbles/lib"
+  ];
 
   meta = {
     description = "Cross-platform iMessage client";
