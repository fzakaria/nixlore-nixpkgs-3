From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] kde5.kcalcore: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:21 +0000
Message-ID: <16537.patch.757cb6ceb1ba@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/757cb6ceb1bad195e67ec25ac122f090966c5b5a
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kcalcore.nix     | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcalcore.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 03353231b494..85f10d266d49 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -43,6 +43,7 @@ let
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
     kcalc = callPackage ./kcalc.nix {};
+    kcalcore = callPackage ./kcalcore.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
new file mode 100644
index 000000000000..50b9599b1e2e
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
@@ -0,0 +1,24 @@
+{ extra-cmake-modules
+, kdeApp
+, kdelibs4support
+, kdoctools
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kcalcore";
+  meta = {
+    description = "The KDE calendar access library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kdelibs4support
+    kdoctools
+    libical
+  ];
+}
