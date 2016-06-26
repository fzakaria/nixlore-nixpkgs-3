From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] kde5.kholidays: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:20 +0000
Message-ID: <16537.patch.38b12e7492f1@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/38b12e7492f15c4aaeafe5c1cecde6e206866c10
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix         |  1 +
 .../kde-5/applications-16.04/kholidays.nix       | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kholidays.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index dc2ebe8dc867..03353231b494 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -48,6 +48,7 @@ let
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
+    kholidays = callPackage ./kholidays.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kholidays.nix b/pkgs/desktops/kde-5/applications-16.04/kholidays.nix
new file mode 100644
index 000000000000..7ec39c8f6714
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kholidays.nix
@@ -0,0 +1,16 @@
+{ extra-cmake-modules
+, kdeApp
+, lib
+}:
+
+kdeApp {
+  name = "kholidays";
+  meta = {
+    description = "Holiday calculation library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+}
