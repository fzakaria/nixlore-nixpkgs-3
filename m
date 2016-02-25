From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] kde5.kdepimlibs: init at 16.04
Date: Thu, 25 Feb 2016 21:27:18 +0000
Message-ID: <13462.patch.064746a8cdd5@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/064746a8cdd57de7ba65b0f3c2d4691f9c6a76e8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kdepimlibs.nix   | 69 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index c865c2ceae49..b1b16829cb8c 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -47,6 +47,7 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdepimlibs = callPackage ./kdepimlibs.nix {};
     kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
new file mode 100644
index 000000000000..abf83a5743bb
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
@@ -0,0 +1,69 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, kitemviews
+, kio
+, kdesignerplugin
+, kdbusaddons
+, kitemmodels
+, kguiaddons
+, kiconthemes
+, akonadi
+, kmime
+, shared_mime_info
+, phonon
+, kcontacts
+, kcalcore
+, kdelibs4support
+, libical
+, kldap
+, openldap
+, cyrus_sasl
+, kmbox
+, boost
+}:
+
+kdeApp {
+  name = "kdepimlibs";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    akonadi
+    kcontacts
+    kitemviews
+    kio
+    kdesignerplugin
+    kdbusaddons
+    kitemmodels
+    kguiaddons
+    kiconthemes
+    kmime
+    shared_mime_info
+    phonon
+    kcalcore
+    kdelibs4support
+    libical
+    kldap
+    openldap
+    cyrus_sasl
+    kmbox
+    boost
+  ];
+
+  postInstall = ''
+    wrapQtProgram "$out/bin/akonadi2xml"
+    wrapQtProgram "$out/bin/akonadiselftest"
+  '';
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
