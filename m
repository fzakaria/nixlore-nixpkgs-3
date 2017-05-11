From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kcalutils: init at 17.04.0
Date: Thu, 11 May 2017 07:00:35 +0000
Message-ID: <25697.patch.ab3bd4c4da6f@nixpkgs.nixlore.dev>
In-Reply-To: <25697@nixpkgs.nixlore.dev>
References: <25697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25697/commits/ab3bd4c4da6f957f6fd8a1e240f8cae1a278bcee
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix   |  1 +
 pkgs/applications/kde/kcalutils.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/kde/kcalutils.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 5a27c6b71feb..b4da77887e79 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -63,6 +63,7 @@ let
       kdenlive = callPackage ./kdenlive.nix {};
       kcalc = callPackage ./kcalc.nix {};
       kcalcore = callPackage ./kcalcore.nix {};
+      kcalutils = callPackage ./kcalutils.nix {};
       kcachegrind = callPackage ./kcachegrind.nix {};
       kcolorchooser = callPackage ./kcolorchooser.nix {};
       kcontacts = callPackage ./kcontacts.nix {};
diff --git a/pkgs/applications/kde/kcalutils.nix b/pkgs/applications/kde/kcalutils.nix
new file mode 100644
index 000000000000..38e396e4b78d
--- /dev/null
+++ b/pkgs/applications/kde/kcalutils.nix
@@ -0,0 +1,18 @@
+{ kdeApp, lib, kdeWrapper
+, extra-cmake-modules, kdoctools
+, kcalcore, kdelibs4support, kidentitymanagement, grantlee
+}:
+
+kdeApp {
+  name = "kcalutils";
+  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  propagatedBuildInputs = [
+    kidentitymanagement
+    grantlee
+    kcalcore kdelibs4support
+  ];
+
+  enableParallelBuilding = true;
+}
