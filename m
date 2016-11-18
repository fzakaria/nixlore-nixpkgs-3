From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] kde5.kcalutils: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:21 +0000
Message-ID: <20531.patch.6057d2f3879b@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/6057d2f3879b5833190fb3eeee1f86d735145c79
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../desktops/kde-5/applications/kcalutils.nix | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kcalutils.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 37e2f24bb3b8..6c925ae0c3d0 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -49,6 +49,7 @@ let
     kdenlive = callPackage ./kdenlive.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
+    kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kcalutils.nix b/pkgs/desktops/kde-5/applications/kcalutils.nix
new file mode 100644
index 000000000000..21c6d1a9833e
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kcalutils.nix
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
