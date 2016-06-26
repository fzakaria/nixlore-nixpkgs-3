From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] kde5.kimap: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:32 +0000
Message-ID: <16537.patch.cfd3486ce947@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/cfd3486ce9478b20e72b67b5678314ce2b5347d9
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kimap.nix        | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kimap.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index b16b1f33e5b2..cd1207fbcd2d 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -58,6 +58,7 @@ let
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
+    kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
     kmime = callPackage ./kmime.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kimap.nix b/pkgs/desktops/kde-5/applications-16.04/kimap.nix
new file mode 100644
index 000000000000..23343589f692
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kimap.nix
@@ -0,0 +1,27 @@
+{ cyrus_sasl
+, extra-cmake-modules
+, kcoreaddons
+, kdeApp
+, ki18n
+, kio
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kimap";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcoreaddons
+    ki18n
+    kio
+    kmime
+  ];
+}
