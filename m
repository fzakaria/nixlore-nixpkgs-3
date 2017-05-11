From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ktnef: init at 17.04.0
Date: Thu, 11 May 2017 07:00:38 +0000
Message-ID: <25697.patch.a9c4e8a2d24c@nixpkgs.nixlore.dev>
In-Reply-To: <25697@nixpkgs.nixlore.dev>
References: <25697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25697/commits/a9c4e8a2d24c880f448b73c9cc38965fb9e5773e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix |  1 +
 pkgs/applications/kde/ktnef.nix   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/kde/ktnef.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 2bc758a1ca49..6dcd7a83b752 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -83,6 +83,7 @@ let
       konsole = callPackage ./konsole.nix {};
       kpimtextedit = callPackage ./kpimtextedit.nix {};
       krfb = callPackage ./krfb.nix {};
+      ktnef = callPackage ./ktnef.nix {};
       kwalletmanager = callPackage ./kwalletmanager.nix {};
       libkdcraw = callPackage ./libkdcraw.nix {};
       libkexiv2 = callPackage ./libkexiv2.nix {};
diff --git a/pkgs/applications/kde/ktnef.nix b/pkgs/applications/kde/ktnef.nix
new file mode 100644
index 000000000000..427ef2726275
--- /dev/null
+++ b/pkgs/applications/kde/ktnef.nix
@@ -0,0 +1,17 @@
+{ kdeApp, lib, kdeWrapper
+, extra-cmake-modules, kdoctools
+, kcalcore, kcalutils, kcontacts, kdelibs4support
+}:
+
+kdeApp {
+  name = "ktnef";
+  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  propagatedBuildInputs = [
+    kcalcore kcalutils kcontacts
+    kdelibs4support
+  ];
+
+  enableParallelBuilding = true;
+}
