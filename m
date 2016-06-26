From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] kde5.kcalutils: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:28 +0000
Message-ID: <16537.patch.dac9599625fe@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/dac9599625feed3d2513f7d0ba76d66e2a8cee20
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kcalutils.nix    | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcalutils.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index fc43be7b57ca..a4a215f6d1ea 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -48,6 +48,7 @@ let
     kblog = callPackage ./kblog.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
+    kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix b/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix
new file mode 100644
index 000000000000..21c6d1a9833e
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix
@@ -0,0 +1,38 @@
+{ extra-cmake-modules
+, grantlee
+, kcalcore
+, kconfig
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, ki18n
+, kidentitymanagement
+, kpimtextedit
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kcalutils";
+  meta = {
+    description = "The KDE calendar utility library ";
+    license = with lib.licenses; [ lgpl2Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    kcalcore
+    kconfig
+    kcoreaddons
+    kdelibs4support
+    kdoctools
+    ki18n
+    kidentitymanagement
+    kpimtextedit
+    libical
+  ];
+}
