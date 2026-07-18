From: "Aryo" <oleg.szew@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordhunter: 1.1.6 -> 1.2.0
Date: Sat, 18 Jul 2026 15:01:52 +0000
Message-ID: <543250.patch.f6d628f1975d@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250/commits/f6d628f1975d1c2e71d214ff38517f1e4cf332d5
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordhunter/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wo/wordhunter/package.nix b/pkgs/by-name/wo/wordhunter/package.nix
index b1a5228e693b..58104eb54883 100644
--- a/pkgs/by-name/wo/wordhunter/package.nix
+++ b/pkgs/by-name/wo/wordhunter/package.nix
@@ -6,11 +6,16 @@
 
 let
   pname = "wordhunter";
-  version = "1.1.6";
+  version = "1.2.0";
 
   src = fetchurl {
     url = "https://github.com/Ironship/WordHunter/releases/download/WordHunter${version}/WordHunter-${version}-x86_64.AppImage";
-    hash = "sha256-0Izr6UA/PiovVAAQhNwJ4jXuUHecFwMqPGL++6bqK+M=";
+    hash = "sha256-7+UD9Ve1jURCqVDKbLfigmm0ouRbNuqMa2OuXATldG8=";
+  };
+
+  metainfo = fetchurl {
+    url = "https://raw.githubusercontent.com/Ironship/WordHunter/WordHunter${version}/packaging/linux/com.wordhunter.app.metainfo.xml";
+    hash = "sha256-L277FShA74pAfx4A/0lBpUmXVpuzn+UpGZj183OMqTQ=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -22,15 +27,15 @@ in
 
   extraInstallCommands = ''
     install -m 444 -D \
-      "${appimageContents}/usr/share/applications/Word Hunter.desktop" \
+      "${appimageContents}/usr/share/applications/com.wordhunter.app.desktop" \
       "$out/share/applications/com.wordhunter.app.desktop"
     substituteInPlace "$out/share/applications/com.wordhunter.app.desktop" \
-      --replace-fail 'Exec=word-hunter-rustified' 'Exec=wordhunter'
+      --replace-fail 'Exec=wordhunter-native' 'Exec=wordhunter'
 
     cp -r "${appimageContents}/usr/share/icons" "$out/share/"
 
     install -m 444 -D \
-      "${appimageContents}/usr/share/metainfo/com.wordhunter.app.metainfo.xml" \
+      "${metainfo}" \
       "$out/share/metainfo/com.wordhunter.app.metainfo.xml"
     substituteInPlace "$out/share/metainfo/com.wordhunter.app.metainfo.xml" \
       --replace-fail \
