From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] update patch
Date: Fri, 03 May 2019 19:39:49 +0000
Message-ID: <60889.patch.c91a6f2f6f9e@nixpkgs.nixlore.dev>
In-Reply-To: <60889@nixpkgs.nixlore.dev>
References: <60889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60889/commits/c91a6f2f6f9e2c9c5c1830df073d59b07dffae33
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks/kservice/no-canonicalize-path.patch |  8 ++++----
 .../kservice/qdiriterator-follow-symlinks.patch        | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kservice/no-canonicalize-path.patch b/pkgs/development/libraries/kde-frameworks/kservice/no-canonicalize-path.patch
index cf98ffb9067f..b8aa0068e10e 100644
--- a/pkgs/development/libraries/kde-frameworks/kservice/no-canonicalize-path.patch
+++ b/pkgs/development/libraries/kde-frameworks/kservice/no-canonicalize-path.patch
@@ -1,8 +1,8 @@
-Index: kservice-5.21.0/src/sycoca/vfolder_menu.cpp
+Index: kservice-5.27.0/src/sycoca/vfolder_menu.cpp
 ===================================================================
---- kservice-5.21.0.orig/src/sycoca/vfolder_menu.cpp
-+++ kservice-5.21.0/src/sycoca/vfolder_menu.cpp
-@@ -415,7 +415,7 @@ VFolderMenu::absoluteDir(const QString &
+--- kservice-5.27.0.orig/src/sycoca/vfolder_menu.cpp
++++ kservice-5.27.0/src/sycoca/vfolder_menu.cpp
+@@ -417,7 +417,7 @@ VFolderMenu::absoluteDir(const QString &
      }
  
      if (!relative) {
diff --git a/pkgs/development/libraries/kde-frameworks/kservice/qdiriterator-follow-symlinks.patch b/pkgs/development/libraries/kde-frameworks/kservice/qdiriterator-follow-symlinks.patch
index cbe13b709508..befc68753a2f 100644
--- a/pkgs/development/libraries/kde-frameworks/kservice/qdiriterator-follow-symlinks.patch
+++ b/pkgs/development/libraries/kde-frameworks/kservice/qdiriterator-follow-symlinks.patch
@@ -1,11 +1,11 @@
-Index: kservice-5.21.0/src/sycoca/kbuildsycoca.cpp
+Index: kservice-5.27.0/src/sycoca/kbuildsycoca.cpp
 ===================================================================
---- kservice-5.21.0.orig/src/sycoca/kbuildsycoca.cpp
-+++ kservice-5.21.0/src/sycoca/kbuildsycoca.cpp
+--- kservice-5.27.0.orig/src/sycoca/kbuildsycoca.cpp
++++ kservice-5.27.0/src/sycoca/kbuildsycoca.cpp
 @@ -203,7 +203,7 @@ bool KBuildSycoca::build()
-         QSet<QString> relFiles;
          const QStringList dirs = QStandardPaths::locateAll(QStandardPaths::GenericDataLocation, m_resourceSubdir, QStandardPaths::LocateDirectory);
-         Q_FOREACH (const QString &dir, dirs) {
+         qCDebug(SYCOCA) << "Looking for subdir" << m_resourceSubdir << "=>" << dirs;
+         for (const QString &dir : dirs) {
 -            QDirIterator it(dir, QDirIterator::Subdirectories);
 +            QDirIterator it(dir, QDirIterator::Subdirectories | QDirIterator::FollowSymlinks);
              while (it.hasNext()) {
