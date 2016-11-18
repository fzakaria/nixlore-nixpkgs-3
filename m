From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] kde5.kmbox: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:26 +0000
Message-ID: <20531.patch.b3d15ad9ecf6@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/b3d15ad9ecf67bedd0afa23e17300dcb9153c6c6
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  5 +++--
 pkgs/desktops/kde-5/applications/kmbox.nix   | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/desktops/kde-5/applications/kmbox.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index e815b98f31dc..605e20e6dd72 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -61,11 +61,12 @@ let
     kholidays = callPackage ./kholidays.nix {};
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
     kimap = callPackage ./kimap.nix {};
-    kmime = callPackage ./kmime.nix {};
-    kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
+    kmbox = callPackage ./kmbox.nix {};
+    kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kmbox.nix b/pkgs/desktops/kde-5/applications/kmbox.nix
new file mode 100644
index 000000000000..f9455f4a1646
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kmbox.nix
@@ -0,0 +1,19 @@
+{ ecm
+, kdeApp
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kmbox";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    kmime
+  ];
+}
