From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] kde5.kdgantt2: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:30 +0000
Message-ID: <16537.patch.02cda2f3142e@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/02cda2f3142efea566d75aebc460c2a62270339c
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  2 ++
 .../kde-5/applications-16.04/kdgantt2.nix     | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index c8fc51d7690e..662d318c280e 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -51,8 +51,10 @@ let
     kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kcontacts = callPackage ./kcontacts {};
+    kdgantt2 = callPackage ./kdgantt2 {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdgantt2 = callPackage ./kdgantt2.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix b/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix
new file mode 100644
index 000000000000..d056450372c8
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix
@@ -0,0 +1,19 @@
+{ extra-cmake-modules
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    ki18n
+  ];
+}
