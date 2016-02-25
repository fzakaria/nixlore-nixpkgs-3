From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] kde5.kcontacts: init at 16.04
Date: Thu, 25 Feb 2016 21:27:11 +0000
Message-ID: <13462.patch.dce46a6c7acb@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/dce46a6c7acb8e3c042b6581ab6ff678c431195a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kcontacts.nix    | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcontacts.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 767710130bb0..8f0fc7f1a4fb 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -43,6 +43,7 @@ let
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
+    kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
new file mode 100644
index 000000000000..e7dbcf36dfd1
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
@@ -0,0 +1,30 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, kcoreaddons
+, kconfig
+, kcodecs
+}:
+
+kdeApp {
+  name = "kcontacts";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    kcodecs
+    kcoreaddons
+    kconfig
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
