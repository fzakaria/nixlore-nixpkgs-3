From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] kde5.ktnef: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:35 +0000
Message-ID: <16537.patch.2bd404a7ee5f@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/2bd404a7ee5ffec0c0fdd3d05872bc0001c14e12
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/ktnef.nix        | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/ktnef.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index be4b49186b59..af048f97099d 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -66,6 +66,7 @@ let
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
+    ktnef = callPackage ./ktnef.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/ktnef.nix b/pkgs/desktops/kde-5/applications-16.04/ktnef.nix
new file mode 100644
index 000000000000..a0a43bb0e0c2
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/ktnef.nix
@@ -0,0 +1,29 @@
+{ extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "ktnef";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdoctools
+    libical
+  ];
+}
