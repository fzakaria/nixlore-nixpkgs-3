From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] kde5.kldap: init at 16.04
Date: Thu, 25 Feb 2016 21:27:12 +0000
Message-ID: <13462.patch.704e4eb7a4f5@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/704e4eb7a4f54288c44477da5648ef6db0ef483f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kldap.nix        | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kldap.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 8f0fc7f1a4fb..ee2c57a5cb11 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -48,6 +48,7 @@ let
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     kio-extras = callPackage ./kio-extras.nix {};
+    kldap = callPackage ./kldap.nix {};
     konsole = callPackage ./konsole.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kldap.nix b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
new file mode 100644
index 000000000000..2741c9c6b50d
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
@@ -0,0 +1,34 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, kcompletion
+, kwidgetsaddons
+, openldap
+, cyrus_sasl
+}:
+
+kdeApp {
+  name = "kldap";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    kcompletion
+    kwidgetsaddons
+    openldap
+    cyrus_sasl
+  ];
+
+  propagatedBuildInputs = [
+    cyrus_sasl
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
