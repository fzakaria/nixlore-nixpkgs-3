From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] kde5.kdepim-runtime: init at 16.04
Date: Thu, 25 Feb 2016 21:27:20 +0000
Message-ID: <13462.patch.9c4823b4afa8@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/9c4823b4afa86212c1da9aee4f40214dcacc3287
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../applications-16.04/kdepim-runtime.nix     | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 6fb731e8d009..67117cc8ac3f 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -49,6 +49,7 @@ let
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kdepim = callPackage ./kdepim.nix {};
     kdepimlibs = callPackage ./kdepimlibs.nix {};
+    kdepim-runtime = callPackage ./kdepim-runtime.nix {};
     kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
new file mode 100644
index 000000000000..3cb45d2913ce
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
@@ -0,0 +1,42 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, akonadi
+, shared_mime_info
+, qtxmlpatterns
+, qtwebkit
+, kdelibs4support
+, knotifyconfig
+, kross
+}:
+
+kdeApp {
+  name = "kdepim-runtime";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    akonadi
+    shared_mime_info
+    qtxmlpatterns
+    qtwebkit
+    kdelibs4support
+    knotifyconfig
+    kross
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
