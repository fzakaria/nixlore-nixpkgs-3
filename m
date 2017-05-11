From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kcalcore: init at 17.04.0
Date: Thu, 11 May 2017 07:00:34 +0000
Message-ID: <25697.patch.fee548048d6b@nixpkgs.nixlore.dev>
In-Reply-To: <25697@nixpkgs.nixlore.dev>
References: <25697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25697/commits/fee548048d6b6b0bde2fa892c0f62a47ac8e0177
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix  |  1 +
 pkgs/applications/kde/kcalcore.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/applications/kde/kcalcore.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 827cb34e22e5..5a27c6b71feb 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -62,6 +62,7 @@ let
       kate = callPackage ./kate.nix {};
       kdenlive = callPackage ./kdenlive.nix {};
       kcalc = callPackage ./kcalc.nix {};
+      kcalcore = callPackage ./kcalcore.nix {};
       kcachegrind = callPackage ./kcachegrind.nix {};
       kcolorchooser = callPackage ./kcolorchooser.nix {};
       kcontacts = callPackage ./kcontacts.nix {};
diff --git a/pkgs/applications/kde/kcalcore.nix b/pkgs/applications/kde/kcalcore.nix
new file mode 100644
index 000000000000..c44b513a38f1
--- /dev/null
+++ b/pkgs/applications/kde/kcalcore.nix
@@ -0,0 +1,16 @@
+{ kdeApp, lib, kdeWrapper
+, extra-cmake-modules, kdoctools
+, kdelibs4support, libical
+}:
+
+kdeApp {
+  name = "kcalcore";
+  meta.license = with lib.licenses; [ lgpl21 gpl3 ];
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  propagatedBuildInputs = [
+    kdelibs4support libical
+  ];
+
+  enableParallelBuilding = true;
+}
