From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] kde5.kmbox: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:34 +0000
Message-ID: <16537.patch.d85c3dbe1457@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/d85c3dbe14572cc0ab9bae916e5d676f93ec553c
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kmbox.nix        | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmbox.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 8c7771deb0ae..be4b49186b59 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -61,6 +61,7 @@ let
     kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kldap = callPackage ./kldap.nix {};
+    kmbox = callPackage ./kmbox.nix {};
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmbox.nix b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
new file mode 100644
index 000000000000..d52811a28982
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
@@ -0,0 +1,19 @@
+{ extra-cmake-modules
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kmime
+  ];
+}
