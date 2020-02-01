From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbruch: Init at 20.04.3
Date: Sat, 01 Feb 2020 22:44:46 +0000
Message-ID: <79053.patch.a502096c8d07@nixpkgs.nixlore.dev>
In-Reply-To: <79053@nixpkgs.nixlore.dev>
References: <79053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79053/commits/a502096c8d077c26a629c572cee0f7f8902cc708
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #62168
---
 pkgs/applications/kde/default.nix |  1 +
 pkgs/applications/kde/kbruch.nix  | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/applications/kde/kbruch.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index ea2e37224194..a603a9a5705d 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -96,6 +96,7 @@ let
       kate = callPackage ./kate.nix {};
       kbreakout = callPackage ./kbreakout.nix {};
       kcachegrind = callPackage ./kcachegrind.nix {};
+      kbruch = callPackage ./kbruch.nix {};
       kcalc = callPackage ./kcalc.nix {};
       kcalutils = callPackage ./kcalutils.nix {};
       kcharselect = callPackage ./kcharselect.nix {};
diff --git a/pkgs/applications/kde/kbruch.nix b/pkgs/applications/kde/kbruch.nix
new file mode 100644
index 000000000000..8b8a54f9417d
--- /dev/null
+++ b/pkgs/applications/kde/kbruch.nix
@@ -0,0 +1,14 @@
+{ mkDerivation, lib, extra-cmake-modules, kdoctools
+, kxmlgui, kconfig, kcrash, kwidgetsaddons }:
+
+mkDerivation rec {
+  name = "kbruch";
+
+  buildInputs = [ kxmlgui kconfig kcrash kwidgetsaddons ];
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+
+  meta = with lib; {
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ das_j ajs124 ];
+  };
+}
