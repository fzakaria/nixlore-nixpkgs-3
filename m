From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] kdoctools: set XDG_DATA_DIRS in setupHook
Date: Wed, 21 Oct 2015 14:31:16 +0000
Message-ID: <10514.patch.59d9b721340f@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/59d9b721340f73ce62ac0194853a34ba50aa73ee
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks-5.15/kdoctools/default.nix      | 1 +
 .../libraries/kde-frameworks-5.15/kdoctools/setup-hook.sh    | 5 +++++
 pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh       | 1 -
 3 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/kde-frameworks-5.15/kdoctools/setup-hook.sh

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/default.nix b/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/default.nix
index f67c19f42395..138c3fc33b94 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/default.nix
@@ -4,6 +4,7 @@
 
 kdeFramework {
   name = "kdoctools";
+  setupHook = ./setup-hook.sh;
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [ karchive ];
   propagatedBuildInputs = [ ki18n ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/setup-hook.sh b/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/setup-hook.sh
new file mode 100644
index 000000000000..5cfffbd622d1
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks-5.15/kdoctools/setup-hook.sh
@@ -0,0 +1,5 @@
+addXdgData() {
+    addToSearchPath XDG_DATA_DIRS "$1/share"
+}
+
+envHooks+=(addXdgData)
diff --git a/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh b/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
index 156d794af7ff..4eda9f82faa2 100644
--- a/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
+++ b/pkgs/development/libraries/qt-5/5.5/make-qt-wrapper.sh
@@ -2,7 +2,6 @@ addQtDependency() {
     addToSearchPath QT_PLUGIN_PATH "$1/lib/qt5/plugins"
     addToSearchPath QML_IMPORT_PATH "$1/lib/qt5/imports"
     addToSearchPath QML2_IMPORT_PATH "$1/lib/qt5/qml"
-    addToSearchPath XDG_DATA_DIRS "$1/share"
 }
 
 wrapQtProgram() {
