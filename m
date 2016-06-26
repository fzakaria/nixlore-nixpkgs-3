From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] kde5.kontactinterface: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:36 +0000
Message-ID: <16537.patch.325f22afc065@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/325f22afc065dcb8149800f13edceeb3fde2964d
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../applications-16.04/kontactinterface.nix   | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index af048f97099d..1b16617accae 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -65,6 +65,7 @@ let
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
+    kontactinterface = callPackage ./kontactinterface.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     ktnef = callPackage ./ktnef.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix b/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix
new file mode 100644
index 000000000000..d4738cfab272
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix
@@ -0,0 +1,29 @@
+{ extra-cmake-modules
+, kcoreaddons
+, kdeApp
+, ki18n
+, kiconthemes
+, kparts
+, kwindowsystem
+, kxmlgui
+, lib
+}:
+
+kdeApp {
+  name = "kontactinterface";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcoreaddons
+    ki18n
+    kiconthemes
+    kparts
+    kwindowsystem
+    kxmlgui
+  ];
+}
