From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] kde5.kontactinterface: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:29 +0000
Message-ID: <20531.patch.dae868563205@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/dae868563205e1a91eb1925b582e8c1fbbcd66c2
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../kde-5/applications/kontactinterface.nix   | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kontactinterface.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index ab6630e6c943..26d00dbfdb07 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -67,6 +67,7 @@ let
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
+    kontactinterface = callPackage ./kontactinterface.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     ktnef = callPackage ./ktnef.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kontactinterface.nix b/pkgs/desktops/kde-5/applications/kontactinterface.nix
new file mode 100644
index 000000000000..ecc016a6b872
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kontactinterface.nix
@@ -0,0 +1,29 @@
+{ ecm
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
+    ecm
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
