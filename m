From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] kde5.kpimtextedit: init at 16.04
Date: Thu, 25 Feb 2016 21:27:16 +0000
Message-ID: <13462.patch.5dda0c0f6a31@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/5dda0c0f6a31530e4545b8b6b747a2291e0db175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kpimtextedit.nix | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index b248f6ed9b02..f30c5d6ed09f 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -53,6 +53,7 @@ let
     kldap = callPackage ./kldap.nix {};
     kmime = callPackage ./kmime.nix {};
     konsole = callPackage ./konsole.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
new file mode 100644
index 000000000000..bde9755d52a4
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
@@ -0,0 +1,39 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, grantlee
+, kcoreaddons
+, kemoticons
+, sonnet
+, ktextwidgets
+, kwidgetsaddons
+, kio
+, kiconthemes
+}:
+
+kdeApp {
+  name = "kpimtextedit";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    grantlee
+    kcoreaddons
+    kemoticons
+    sonnet
+    ktextwidgets
+    kwidgetsaddons
+    kio
+    kiconthemes
+  ];
+
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
