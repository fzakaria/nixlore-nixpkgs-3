From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] kde5.akonadi-calendar: init at 16.04
Date: Thu, 25 Feb 2016 21:27:17 +0000
Message-ID: <13462.patch.348323624ecf@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/348323624ecf88b01b0f27e2685e306422728e13
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications-16.04/akonadi-calendar.nix   | 30 +++++++++++++++++++
 .../kde-5/applications-16.04/default.nix      |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
new file mode 100644
index 000000000000..e12c13f1bc66
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
@@ -0,0 +1,30 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, kio
+, kwallet
+}:
+
+kdeApp {
+  name = "akonadi-calendar";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    kio
+    kwallet
+
+  ];
+
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index f30c5d6ed09f..c865c2ceae49 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -31,6 +31,7 @@ let
     kdelibs = callPackage ./kdelibs { inherit (pkgs) attica phonon; };
 
     akonadi = callPackage ./akonadi.nix {};
+    akonadi-calendar = callPackage ./akonadi-calendar.nix {};
     ark = callPackage ./ark.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
     dolphin = callPackage ./dolphin.nix {};
