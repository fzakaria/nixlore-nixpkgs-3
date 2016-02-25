From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] kde5.kmbox: init at 16.04
Date: Thu, 25 Feb 2016 21:27:13 +0000
Message-ID: <13462.patch.1de5f70d1934@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/1de5f70d1934d39e5dbeac0b3d95e8e6d5118041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kmbox.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmbox.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index ee2c57a5cb11..818e85af99f8 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -46,6 +46,7 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kmbox = callPackage ./kmbox.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     kio-extras = callPackage ./kio-extras.nix {};
     kldap = callPackage ./kldap.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmbox.nix b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
new file mode 100644
index 000000000000..ae2b5afb2c35
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
@@ -0,0 +1,24 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, kmime
+}:
+
+kdeApp {
+  name = "kmbox";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    kmime
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
