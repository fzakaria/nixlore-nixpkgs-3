From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] kde5.kdepim: init at 16.04
Date: Thu, 25 Feb 2016 21:27:19 +0000
Message-ID: <13462.patch.3eec94edc937@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/3eec94edc937e350ae30ed58c2c68f33dea58982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kdepim.nix       | 60 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index b1b16829cb8c..6fb731e8d009 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -47,6 +47,7 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdepim = callPackage ./kdepim.nix {};
     kdepimlibs = callPackage ./kdepimlibs.nix {};
     kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
new file mode 100644
index 000000000000..d74caf95cbb1
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
@@ -0,0 +1,60 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, akonadi
+, qtwebkit
+, qtx11extras
+, grantlee
+, gpgme
+, kdelibs4support
+, kwallet
+, knewstuff
+, kcmutils
+, kdewebkit
+, knotifyconfig
+, khtml
+, phonon
+, kdnssd
+, ktexteditor
+, kpimtextedit
+}:
+
+kdeApp {
+  name = "kdepim";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    akonadi
+    grantlee
+    qtwebkit
+    qtx11extras
+    gpgme
+    kdelibs4support
+    kwallet
+    knewstuff
+    kcmutils
+    kdewebkit
+    knotifyconfig
+    khtml
+    phonon
+    kdnssd
+    ktexteditor
+    kpimtextedit
+  ];
+
+  postInstall = ''
+    ls -l $out/bin
+    wrapQtProgram "$out/bin/kcalc"
+  '';
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
