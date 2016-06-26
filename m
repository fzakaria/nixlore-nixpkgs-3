From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] kde5.kidentitymanagement: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:26 +0000
Message-ID: <16537.patch.9a70ea164e92@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/9a70ea164e921400e94f4c13082eae9c4773ec74
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kidentitymanagement.nix                   | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 9ccf96b41d57..9a3fba0948bc 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -53,6 +53,7 @@ let
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
+    kidentitymanagement = callPackage ./kidentitymanagement.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix b/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix
new file mode 100644
index 000000000000..6035f9264bea
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix
@@ -0,0 +1,32 @@
+{ extra-cmake-modules
+, kcompletion
+, kcoreaddons
+, kdeApp
+, kemoticons
+, kio
+, kpimtextedit
+, ktextwidgets
+, kxmlgui
+, lib
+}:
+
+kdeApp {
+  name = "kidentitymanagement";
+  meta = {
+    description = "Manage PIM identity";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcompletion
+    kcoreaddons
+    kemoticons
+    kio
+    kpimtextedit
+    ktextwidgets
+    kxmlgui
+  ];
+}
