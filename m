From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] kde5.kmailtransport: init at 16.04
Date: Thu, 25 Feb 2016 21:27:15 +0000
Message-ID: <13462.patch.18e2794e7f3e@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/18e2794e7f3e4162b5cfb53bcb006880c6c8a60c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../applications-16.04/kmailtransport.nix     | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 0f7dd3fa947e..b248f6ed9b02 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -46,6 +46,7 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     kio-extras = callPackage ./kio-extras.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
new file mode 100644
index 000000000000..e34f09cb580c
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
@@ -0,0 +1,33 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, kcmutils
+, kwallet
+, kmime
+, akonadi
+}:
+
+kdeApp {
+  name = "kmailtransport";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    kcmutils
+    kmime
+    kwallet
+    akonadi
+
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
