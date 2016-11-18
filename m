From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] kde5.kdgantt2: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:23 +0000
Message-ID: <20531.patch.871df2c51a4d@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/871df2c51a4d003c60aff362b1ffcf6bea2aa428
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  3 ++-
 pkgs/desktops/kde-5/applications/kdgantt2.nix | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/kde-5/applications/kdgantt2.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 25cd72a565c5..1a37b5dca61e 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -46,7 +46,6 @@ let
     kalarmcal = callPackage ./kalarmcal.nix {};
     kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
-    kdenlive = callPackage ./kdenlive.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
     kcalutils = callPackage ./kcalutils.nix {};
@@ -54,7 +53,9 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdenlive = callPackage ./kdenlive.nix {};
     kdf = callPackage ./kdf.nix {};
+    kdgantt2 = callPackage ./kdgantt2.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kdgantt2.nix b/pkgs/desktops/kde-5/applications/kdgantt2.nix
new file mode 100644
index 000000000000..321a8b6fcf55
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kdgantt2.nix
@@ -0,0 +1,19 @@
+{ ecm
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kdgantt2";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    ki18n
+  ];
+}
