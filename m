From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] kde5.libkleo: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:37 +0000
Message-ID: <16537.patch.fe9459cbbe70@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/fe9459cbbe70155c02eb9fc3785968ffec085b21
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/libkleo.nix      | 35 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libkleo.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 1b16617accae..888cbc42c6c5 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -71,6 +71,7 @@ let
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
+    libkleo = callPackage ./libkleo.nix {};
     libkomparediff2 = callPackage ./libkomparediff2.nix {};
     okular = callPackage ./okular.nix {};
     print-manager = callPackage ./print-manager.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/libkleo.nix b/pkgs/desktops/kde-5/applications-16.04/libkleo.nix
new file mode 100644
index 000000000000..955636c67dcd
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libkleo.nix
@@ -0,0 +1,35 @@
+{ extra-cmake-modules
+, gpgmepp
+, kcompletion
+, kconfig
+, kcoreaddons
+, kdeApp
+, ki18n
+, kpimtextedit
+, ktextwidgets
+, kwidgetsaddons
+, kwindowsystem
+, lib
+}:
+
+kdeApp {
+  name = "libkleo";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    gpgmepp
+    kcompletion
+    kconfig
+    kcoreaddons
+    ki18n
+    kpimtextedit
+    ktextwidgets
+    kwidgetsaddons
+    kwindowsystem
+  ];
+}
