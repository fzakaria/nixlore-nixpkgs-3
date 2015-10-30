From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] kwin: update patches
Date: Fri, 30 Oct 2015 21:47:10 +0000
Message-ID: <10731.patch.a6b201fd2cd2@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/a6b201fd2cd248c3d16984f31e2c714014020853
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-qdiriterator-follow-symlinks.patch   | 25 +++++++++++++++++++
 pkgs/desktops/plasma-5.4/kwin/default.nix     |  2 +-
 .../kwin-import-plugin-follow-symlinks.patch  | 13 ----------
 3 files changed, 26 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/desktops/plasma-5.4/kwin/0001-qdiriterator-follow-symlinks.patch
 delete mode 100644 pkgs/desktops/plasma-5.4/kwin/kwin-import-plugin-follow-symlinks.patch

diff --git a/pkgs/desktops/plasma-5.4/kwin/0001-qdiriterator-follow-symlinks.patch b/pkgs/desktops/plasma-5.4/kwin/0001-qdiriterator-follow-symlinks.patch
new file mode 100644
index 000000000000..797a32fc5f83
--- /dev/null
+++ b/pkgs/desktops/plasma-5.4/kwin/0001-qdiriterator-follow-symlinks.patch
@@ -0,0 +1,25 @@
+From 78a4b554187c18fd86b62089f7730c4273fadd4c Mon Sep 17 00:00:00 2001
+From: Thomas Tuegel <ttuegel@gmail.com>
+Date: Wed, 14 Oct 2015 07:05:22 -0500
+Subject: [PATCH] qdiriterator follow symlinks
+
+---
+ clients/aurorae/src/aurorae.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/clients/aurorae/src/aurorae.cpp b/clients/aurorae/src/aurorae.cpp
+index 781c960..ad5f420 100644
+--- a/clients/aurorae/src/aurorae.cpp
++++ b/clients/aurorae/src/aurorae.cpp
+@@ -211,7 +211,7 @@ void Helper::init()
+     // so let's try to locate our plugin:
+     QString pluginPath;
+     for (const QString &path : m_engine->importPathList()) {
+-        QDirIterator it(path, QDirIterator::Subdirectories);
++        QDirIterator it(path, QDirIterator::Subdirectories | QDirIterator::FollowSymlinks);
+         while (it.hasNext()) {
+             it.next();
+             QFileInfo fileInfo = it.fileInfo();
+-- 
+2.5.2
+
diff --git a/pkgs/desktops/plasma-5.4/kwin/default.nix b/pkgs/desktops/plasma-5.4/kwin/default.nix
index 626859e6e23e..6afdf33e1bba 100644
--- a/pkgs/desktops/plasma-5.4/kwin/default.nix
+++ b/pkgs/desktops/plasma-5.4/kwin/default.nix
@@ -23,7 +23,7 @@ plasmaPackage {
     kactivities kdeclarative kglobalaccel ki18n kio kwindowsystem
     plasma-framework qtdeclarative qtx11extras
   ];
-  patches = [ ./kwin-import-plugin-follow-symlinks.patch ];
+  patches = [ ./0001-qdiriterator-follow-symlinks.patch ];
   postInstall = ''
     wrapKDEProgram "$out/bin/kwin_x11"
     wrapKDEProgram "$out/bin/kwin_wayland"
diff --git a/pkgs/desktops/plasma-5.4/kwin/kwin-import-plugin-follow-symlinks.patch b/pkgs/desktops/plasma-5.4/kwin/kwin-import-plugin-follow-symlinks.patch
deleted file mode 100644
index fd1f35d717e3..000000000000
--- a/pkgs/desktops/plasma-5.4/kwin/kwin-import-plugin-follow-symlinks.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/clients/aurorae/src/aurorae.cpp b/clients/aurorae/src/aurorae.cpp
-index 26b44a9..d14e226 100644
---- a/clients/aurorae/src/aurorae.cpp
-+++ b/clients/aurorae/src/aurorae.cpp
-@@ -73,7 +73,7 @@ void AuroraeFactory::init()
-     // so let's try to locate our plugin:
-     QString pluginPath;
-     for (const QString &path : m_engine->importPathList()) {
--        QDirIterator it(path, QDirIterator::Subdirectories);
-+        QDirIterator it(path, QDirIterator::Subdirectories | QDirIterator::FollowSymlinks);
-         while (it.hasNext()) {
-             it.next();
-             QFileInfo fileInfo = it.fileInfo();
