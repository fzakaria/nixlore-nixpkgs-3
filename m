From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] kde5.kblog: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:22 +0000
Message-ID: <16537.patch.faa7ea5a9c32@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/faa7ea5a9c32b841ee10d240c6ad703f49e71519
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kblog.nix        | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kblog.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 85f10d266d49..11f94b3244be 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -42,6 +42,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
+    kblog = callPackage ./kblog.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kblog.nix b/pkgs/desktops/kde-5/applications-16.04/kblog.nix
new file mode 100644
index 000000000000..d097fd6d430a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kblog.nix
@@ -0,0 +1,34 @@
+{ extra-cmake-modules
+, kcalcore
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kio
+, kxmlrpcclient
+, lib
+, libical
+, syndication
+}:
+
+kdeApp {
+  name = "kblog";
+  meta = {
+    description = "A blogging library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcalcore
+    kcoreaddons
+    kdelibs4support
+    kdoctools
+    kio
+    kxmlrpcclient
+    libical
+    syndication
+  ];
+}
