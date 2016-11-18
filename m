From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] kde5.grantleetheme: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:16 +0000
Message-ID: <20531.patch.3231d7101494@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/3231d71014945f4d8ae25f098edde78c0ee3727d
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../kde-5/applications/grantleetheme.nix      | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/grantleetheme.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 7c12c54c1b5d..b3276561a6e2 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -41,6 +41,7 @@ let
     };
     filelight = callPackage ./filelight.nix {};
     gpgmepp = callPackage ./gpgmepp.nix {};
+    grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
diff --git a/pkgs/desktops/kde-5/applications/grantleetheme.nix b/pkgs/desktops/kde-5/applications/grantleetheme.nix
new file mode 100644
index 000000000000..109170e0f14c
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/grantleetheme.nix
@@ -0,0 +1,25 @@
+{ extra-cmake-modules
+, grantlee
+, kdeApp
+, ki18n
+, kiconthemes
+, knewstuff
+, lib
+}:
+
+kdeApp {
+  name = "grantleetheme";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    ki18n
+    kiconthemes
+    knewstuff
+  ];
+}
