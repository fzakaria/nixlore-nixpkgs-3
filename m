From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] kde5.kcalcore: init at 16.04
Date: Thu, 25 Feb 2016 21:27:10 +0000
Message-ID: <13462.patch.115d76bf4762@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/115d76bf47620d00d2df3340f593c77cba8f3c24
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kcalcore.nix     | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcalcore.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 96df496dca28..767710130bb0 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -41,6 +41,7 @@ let
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
     kcalc = callPackage ./kcalc.nix {};
+    kcalcore = callPackage ./kcalcore.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
new file mode 100644
index 000000000000..f9d9d23b4cb1
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
@@ -0,0 +1,26 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, kdelibs4support
+, libical
+}:
+
+kdeApp {
+  name = "kcalcore";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    kdelibs4support
+    libical
+  ];
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
