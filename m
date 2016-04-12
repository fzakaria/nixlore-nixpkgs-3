From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kde-5: Add libkomparediff2 and okteta.
Date: Tue, 12 Apr 2016 21:17:30 +0000
Message-ID: <14638.patch.2aede9a3da5f@nixpkgs.nixlore.dev>
In-Reply-To: <14638@nixpkgs.nixlore.dev>
References: <14638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14638/commits/2aede9a3da5f03216afcba011f27ba1105ddaf4e
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-15.12/default.nix      |  2 +
 .../applications-15.12/libkomparediff2.nix    | 25 ++++++++
 .../kde-5/applications-15.12/okteta.nix       | 60 +++++++++++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-15.12/libkomparediff2.nix
 create mode 100644 pkgs/desktops/kde-5/applications-15.12/okteta.nix

diff --git a/pkgs/desktops/kde-5/applications-15.12/default.nix b/pkgs/desktops/kde-5/applications-15.12/default.nix
index 5db80b45b8f5..637b44c838fd 100644
--- a/pkgs/desktops/kde-5/applications-15.12/default.nix
+++ b/pkgs/desktops/kde-5/applications-15.12/default.nix
@@ -48,6 +48,8 @@ let
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
+    libkomparediff2 = callPackage ./libkomparediff2.nix {};
+    okteta = callPackage ./okteta.nix {};
     okular = callPackage ./okular.nix {};
     print-manager = callPackage ./print-manager.nix {};
     spectacle = callPackage ./spectacle.nix {};
diff --git a/pkgs/desktops/kde-5/applications-15.12/libkomparediff2.nix b/pkgs/desktops/kde-5/applications-15.12/libkomparediff2.nix
new file mode 100644
index 000000000000..a8fedfcd36ad
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-15.12/libkomparediff2.nix
@@ -0,0 +1,25 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kconfig
+, ki18n
+, kxmlgui
+, kparts
+, kcoreaddons
+, kcodecs
+, kio
+}:
+
+kdeApp {
+  name = "libkomparediff2";
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kconfig ki18n kxmlgui kparts kcoreaddons kcodecs kio
+  ];
+  meta = {
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = [ lib.maintainers.ambrop72 ];
+  };
+}
diff --git a/pkgs/desktops/kde-5/applications-15.12/okteta.nix b/pkgs/desktops/kde-5/applications-15.12/okteta.nix
new file mode 100644
index 000000000000..1048e83f81ae
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-15.12/okteta.nix
@@ -0,0 +1,60 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, qtscript
+, kconfig
+, kconfigwidgets
+, kbookmarks
+, kcodecs
+, kcompletion
+, kdbusaddons
+, kiconthemes
+, ki18n
+, kcmutils
+, kio
+, knewstuff
+, kparts
+, kxmlgui
+, shared_mime_info
+, qca-qt5
+}:
+
+kdeApp {
+  name = "okteta";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    qtscript
+    kconfig
+    kconfigwidgets
+    kbookmarks
+    kcodecs
+    kcompletion
+    kdbusaddons
+    kiconthemes
+    ki18n
+    kcmutils
+    kio
+    knewstuff
+    kparts
+    kxmlgui
+    shared_mime_info
+    qca-qt5
+  ];
+
+  postInstall = ''
+    wrapQtProgram "$out/bin/okteta"
+  '';
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.ambrop72 ];
+  };
+}
