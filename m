From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] kde5.kblog: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:14 +0000
Message-ID: <20531.patch.8a36a6132374@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/8a36a6132374a9664c779e9e4fb1f91a0c76c76f
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/kblog.nix   | 34 ++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kblog.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 5c9b32da64a2..e2cdf9103b72 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -42,6 +42,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
+    kblog = callPackage ./kblog.nix {};
     kdenlive = callPackage ./kdenlive.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kblog.nix b/pkgs/desktops/kde-5/applications/kblog.nix
new file mode 100644
index 000000000000..8f3ab82c3211
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kblog.nix
@@ -0,0 +1,34 @@
+{ ecm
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
+    ecm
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
