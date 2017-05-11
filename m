From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kpimtextedit: init at 17.04.0
Date: Thu, 11 May 2017 07:00:37 +0000
Message-ID: <25697.patch.924555b559ff@nixpkgs.nixlore.dev>
In-Reply-To: <25697@nixpkgs.nixlore.dev>
References: <25697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25697/commits/924555b559ff66a9f52db1b4b289612e36d9435b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix      |  1 +
 pkgs/applications/kde/kpimtextedit.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/kde/kpimtextedit.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 7c9dfc290ce4..2bc758a1ca49 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -81,6 +81,7 @@ let
       kolourpaint = callPackage ./kolourpaint.nix {};
       kompare = callPackage ./kompare.nix {};
       konsole = callPackage ./konsole.nix {};
+      kpimtextedit = callPackage ./kpimtextedit.nix {};
       krfb = callPackage ./krfb.nix {};
       kwalletmanager = callPackage ./kwalletmanager.nix {};
       libkdcraw = callPackage ./libkdcraw.nix {};
diff --git a/pkgs/applications/kde/kpimtextedit.nix b/pkgs/applications/kde/kpimtextedit.nix
new file mode 100644
index 000000000000..1ea78a5aa7ee
--- /dev/null
+++ b/pkgs/applications/kde/kpimtextedit.nix
@@ -0,0 +1,18 @@
+{ kdeApp, lib, kdeWrapper
+, extra-cmake-modules, kdoctools
+, kcodecs, kconfig, kconfigwidgets, kdesignerplugin, kemoticons, kiconthemes, kio
+, grantlee, syntax-highlighting
+}:
+
+kdeApp {
+  name = "kpimtextedit";
+  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  propagatedBuildInputs = [
+    kcodecs kconfig kconfigwidgets kdesignerplugin kemoticons kiconthemes kio
+    grantlee syntax-highlighting
+  ];
+
+  enableParallelBuilding = true;
+}
