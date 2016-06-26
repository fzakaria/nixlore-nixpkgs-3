From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] kde5.kcontacts: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:29 +0000
Message-ID: <16537.patch.0358f6d48b04@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/0358f6d48b04250d80dc121507f84277ba37cd78
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kcontacts.nix    | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcontacts.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index a4a215f6d1ea..c8fc51d7690e 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -50,6 +50,7 @@ let
     kcalcore = callPackage ./kcalcore.nix {};
     kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
+    kcontacts = callPackage ./kcontacts {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
new file mode 100644
index 000000000000..324671f078f2
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
@@ -0,0 +1,26 @@
+{ extra-cmake-modules
+, kcodecs
+, kconfig
+, kcoreaddons
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kcontacts";
+  meta = {
+    description = "Address book API for KDE";
+    license = with lib.licenses; [ lgpl2Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcodecs
+    kconfig
+    kcoreaddons
+    ki18n
+  ];
+}
