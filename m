From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogebra{,6}: install MIME type info
Date: Sun, 27 Dec 2026 14:48:56 +0000
Message-ID: <608080.patch.0b94aab84982@nixpkgs.nixlore.dev>
In-Reply-To: <608080@nixpkgs.nixlore.dev>
References: <608080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608080/commits/0b94aab849826650ef96a65e6dcbabf17d5e0535
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the
```
MimeType=application/vnd.geogebra.file;application/vnd.geogebra.tool
```
line in the GeoGebra desktop entry actually do something; namely that
desktop environments offer to open .ggb/.ggt files with GeoGebra.
---
 pkgs/by-name/ge/geogebra/mimetypes.xml | 13 +++++++++++++
 pkgs/by-name/ge/geogebra/package.nix   |  6 ++++++
 pkgs/by-name/ge/geogebra6/package.nix  |  4 ++++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ge/geogebra/mimetypes.xml

diff --git a/pkgs/by-name/ge/geogebra/mimetypes.xml b/pkgs/by-name/ge/geogebra/mimetypes.xml
new file mode 100644
index 000000000000..9f68c8cb395d
--- /dev/null
+++ b/pkgs/by-name/ge/geogebra/mimetypes.xml
@@ -0,0 +1,13 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/vnd.geogebra.file">
+    <sub-class-of type="application/zip"/>
+    <glob pattern="*.ggb"/>
+    <comment xml:lang="en">GeoGebra File</comment>
+  </mime-type>
+  <mime-type type="application/vnd.geogebra.tool">
+    <sub-class-of type="application/zip"/>
+    <glob pattern="*.ggt"/>
+    <comment xml:lang="en">GeoGebra Tool</comment>
+  </mime-type>
+</mime-info>
diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index c8da56acbc24..ab573d99a5df 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -37,6 +37,8 @@ let
     ];
   };
 
+  mimePackage = ./mimetypes.xml;
+
   meta = {
     description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
     longDescription = ''
@@ -69,6 +71,7 @@ let
       meta
       srcIcon
       desktopItem
+      mimePackage
       ;
 
     preferLocalBuild = true;
@@ -105,6 +108,9 @@ let
 
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      install -Dm644 "${mimePackage}" \
+        "$out/share/mime/packages/geogebra.xml"
     '';
   };
 
diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index be112c9dc76d..9676f3d23d9b 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -13,6 +13,7 @@ let
 
   srcIcon = geogebra.srcIcon;
   desktopItem = geogebra.desktopItem;
+  mimePackage = geogebra.mimePackage;
 
   meta = {
     description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
@@ -69,6 +70,9 @@ let
 
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      install -Dm644 "${mimePackage}" \
+        "$out/share/mime/packages/geogebra.xml"
     '';
   };
 
