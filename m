From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] kde5.klibcleo: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:30 +0000
Message-ID: <20531.patch.f74ddbdb45d2@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/f74ddbdb45d2bf47078490163c4b5ed25d99a33d
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/libkleo.nix | 35 ++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/libkleo.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 26d00dbfdb07..29142715c848 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -73,6 +73,7 @@ let
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
+    libkleo = callPackage ./libkleo.nix {};
     libkomparediff2 = callPackage ./libkomparediff2.nix {};
     okular = callPackage ./okular.nix {};
     print-manager = callPackage ./print-manager.nix {};
diff --git a/pkgs/desktops/kde-5/applications/libkleo.nix b/pkgs/desktops/kde-5/applications/libkleo.nix
new file mode 100644
index 000000000000..f2e9214237a3
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/libkleo.nix
@@ -0,0 +1,35 @@
+{ ecm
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
+    ecm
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
