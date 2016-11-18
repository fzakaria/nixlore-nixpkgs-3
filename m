From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] kde5.kcontacts: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:22 +0000
Message-ID: <20531.patch.5ca51124c217@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/5ca51124c21715678be2ae6d5864562a83f32180
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../desktops/kde-5/applications/kcontacts.nix | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kcontacts.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 6c925ae0c3d0..25cd72a565c5 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -51,6 +51,7 @@ let
     kcalcore = callPackage ./kcalcore.nix {};
     kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
+    kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kdf = callPackage ./kdf.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kcontacts.nix b/pkgs/desktops/kde-5/applications/kcontacts.nix
new file mode 100644
index 000000000000..48b935f51387
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kcontacts.nix
@@ -0,0 +1,26 @@
+{ ecm
+, kcodecs
+, kconfig
+, kcoreaddons
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kcontacts";
+  meta = {
+    description = "Address book API for KDE";
+    license = with lib.licenses; [ lgpl2Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    kcodecs
+    kconfig
+    kcoreaddons
+    ki18n
+  ];
+}
