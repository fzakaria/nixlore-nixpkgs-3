From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] kdeApps_15_08.oxygen-icons: init at 15.04.03
Date: Fri, 30 Oct 2015 21:47:28 +0000
Message-ID: <10731.patch.b93e80a6e8df@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b93e80a6e8df4557ec037d861ec528c9844d1228
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.08/default.nix      |  1 +
 pkgs/applications/kde-apps-15.08/fetchsrcs.sh     |  5 ++---
 pkgs/applications/kde-apps-15.08/oxygen-icons.nix | 13 +++++++++++++
 pkgs/applications/kde-apps-15.08/srcs.nix         |  8 ++++++++
 4 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/kde-apps-15.08/oxygen-icons.nix

diff --git a/pkgs/applications/kde-apps-15.08/default.nix b/pkgs/applications/kde-apps-15.08/default.nix
index f5a815903208..b24c9023caf0 100644
--- a/pkgs/applications/kde-apps-15.08/default.nix
+++ b/pkgs/applications/kde-apps-15.08/default.nix
@@ -60,6 +60,7 @@ let
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
     okular = callPackage ./okular.nix {};
+    oxygen-icons = callPackage ./oxygen-icons.nix {};
     print-manager = callPackage ./print-manager.nix {};
   };
 
diff --git a/pkgs/applications/kde-apps-15.08/fetchsrcs.sh b/pkgs/applications/kde-apps-15.08/fetchsrcs.sh
index e739cc9b1e47..8a4bf33f0196 100755
--- a/pkgs/applications/kde-apps-15.08/fetchsrcs.sh
+++ b/pkgs/applications/kde-apps-15.08/fetchsrcs.sh
@@ -4,14 +4,13 @@
 set -x
 
 # The trailing slash at the end is necessary!
-RELEASE_URL="http://download.kde.org/stable/applications/15.08.2/"
-EXTRA_WGET_ARGS='-A *.tar.xz'
+WGET_ARGS='http://download.kde.org/stable/applications/15.08.2/ http://download.kde.org/stable/applications/15.04.3/src/oxygen-icons-15.04.3.tar.xz -A *.tar.xz'
 
 mkdir tmp; cd tmp
 
 rm -f ../srcs.csv
 
-wget -nH -r -c --no-parent $RELEASE_URL $EXTRA_WGET_ARGS
+wget -nH -r -c --no-parent $WGET_ARGS
 
 find . | while read src; do
     if [[ -f "${src}" ]]; then
diff --git a/pkgs/applications/kde-apps-15.08/oxygen-icons.nix b/pkgs/applications/kde-apps-15.08/oxygen-icons.nix
new file mode 100644
index 000000000000..7259f6353fc1
--- /dev/null
+++ b/pkgs/applications/kde-apps-15.08/oxygen-icons.nix
@@ -0,0 +1,13 @@
+{ kdeApp
+, lib
+, cmake
+}:
+
+kdeApp {
+  name = "oxygen-icons";
+  nativeBuildInputs = [ cmake ];
+  meta = {
+    license = lib.license.lgpl3Plus;
+    maintainers = [ lib.maintainers.ttuegel ];
+  };
+}
diff --git a/pkgs/applications/kde-apps-15.08/srcs.nix b/pkgs/applications/kde-apps-15.08/srcs.nix
index d23a21f4add4..d87fbb6b9787 100644
--- a/pkgs/applications/kde-apps-15.08/srcs.nix
+++ b/pkgs/applications/kde-apps-15.08/srcs.nix
@@ -1866,6 +1866,14 @@
       name = "okular-15.08.2.tar.xz";
     };
   };
+  oxygen-icons = {
+    version = "15.04.3";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/15.04.3/src/oxygen-icons-15.04.3.tar.xz";
+      sha256 = "07npzyrbw2fn1qd04imnv7cz0sisk7yllrwr2y21yr2i1gbncfqk";
+      name = "oxygen-icons-15.04.3.tar.xz";
+    };
+  };
   palapeli = {
     version = "15.08.2";
     src = fetchurl {
