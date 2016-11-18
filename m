From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] kde5.kcalcore: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:13 +0000
Message-ID: <20531.patch.2c2452c75a5f@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/2c2452c75a5f95690910b0445077f947c47f4131
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 pkgs/desktops/kde-5/applications/kcalcore.nix | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kcalcore.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 0e903a9caef3..5c9b32da64a2 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -44,6 +44,7 @@ let
     kate = callPackage ./kate.nix {};
     kdenlive = callPackage ./kdenlive.nix {};
     kcalc = callPackage ./kcalc.nix {};
+    kcalcore = callPackage ./kcalcore.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kcalcore.nix b/pkgs/desktops/kde-5/applications/kcalcore.nix
new file mode 100644
index 000000000000..31b78d81a21c
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kcalcore.nix
@@ -0,0 +1,24 @@
+{ ecm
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
+    ecm
+  ];
+  buildInputs = [
+    kdelibs4support
+    kdoctools
+    libical
+  ];
+}
