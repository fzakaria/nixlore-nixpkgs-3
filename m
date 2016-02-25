From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] kde5.kmime: init at 16.04
Date: Thu, 25 Feb 2016 21:27:14 +0000
Message-ID: <13462.patch.13fb256804a5@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/13fb256804a54e79cdd564c2bbbb7058ef8a7297
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kmime.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmime.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 818e85af99f8..0f7dd3fa947e 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -50,6 +50,7 @@ let
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     kio-extras = callPackage ./kio-extras.nix {};
     kldap = callPackage ./kldap.nix {};
+    kmime = callPackage ./kmime.nix {};
     konsole = callPackage ./konsole.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmime.nix b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
new file mode 100644
index 000000000000..16ae5f663952
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
@@ -0,0 +1,24 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, kcodecs
+}:
+
+kdeApp {
+  name = "kmime";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    kcodecs
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
