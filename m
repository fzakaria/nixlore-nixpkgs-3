From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] kde5.kdewebkit: init at 5.22.0
Date: Sun, 26 Jun 2016 23:31:39 +0000
Message-ID: <16537.patch.89848b78d886@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/89848b78d88652566d5e8d88aabc0b4b45dcdb57
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/frameworks-5.22/kdewebkit.nix | 15 +++++++++++++++
 pkgs/desktops/kde-5/frameworks-5.24/default.nix   |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/frameworks-5.22/kdewebkit.nix

diff --git a/pkgs/desktops/kde-5/frameworks-5.22/kdewebkit.nix b/pkgs/desktops/kde-5/frameworks-5.22/kdewebkit.nix
new file mode 100644
index 000000000000..8f593544e2e6
--- /dev/null
+++ b/pkgs/desktops/kde-5/frameworks-5.22/kdewebkit.nix
@@ -0,0 +1,15 @@
+{ kdeFramework, lib
+, extra-cmake-modules
+, kconfig
+, kcoreaddons
+, kio
+, kparts
+, qt5
+}:
+
+kdeFramework {
+  name = "kdewebkit";
+  meta = { maintainers = [ lib.maintainers.ttuegel ]; };
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ kconfig kcoreaddons kio qt5.qtwebkit kparts ];
+}
diff --git a/pkgs/desktops/kde-5/frameworks-5.24/default.nix b/pkgs/desktops/kde-5/frameworks-5.24/default.nix
index 851c142fe2df..c3c816701daf 100644
--- a/pkgs/desktops/kde-5/frameworks-5.24/default.nix
+++ b/pkgs/desktops/kde-5/frameworks-5.24/default.nix
@@ -72,6 +72,7 @@ let
     kdelibs4support = callPackage ./kdelibs4support {};
     kdesignerplugin = callPackage ./kdesignerplugin.nix {};
     kdesu = callPackage ./kdesu.nix {};
+    kdewebkit = callPackage ./kdewebkit.nix {};
     kdnssd = callPackage ./kdnssd.nix {};
     kdoctools = callPackage ./kdoctools {};
     kemoticons = callPackage ./kemoticons.nix {};
