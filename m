From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] kde5.kpimtextedit: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:25 +0000
Message-ID: <16537.patch.309cb8b20463@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/309cb8b20463162de80bbb871470546df87e662c
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kpimtextedit.nix | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 739cf4049bfd..9ccf96b41d57 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -53,6 +53,7 @@ let
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
new file mode 100644
index 000000000000..3164adbddb67
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
@@ -0,0 +1,32 @@
+{ extra-cmake-modules
+, grantlee
+, kcoreaddons
+, kdeApp
+, kdesignerplugin
+, kemoticons
+, kio
+, ktextwidgets
+, lib
+, sonnet
+}:
+
+kdeApp {
+  name = "kpimtextedit";
+  meta = {
+    description = "Advanced text editor which provide advanced html feature.";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    kcoreaddons
+    kdesignerplugin
+    kemoticons
+    kio
+    ktextwidgets
+    sonnet
+  ];
+}
