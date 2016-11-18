From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] kde5.ktnef: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:28 +0000
Message-ID: <20531.patch.77723fc54db4@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/77723fc54db4e329b524f7b163b06ea0434b03ce
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/ktnef.nix   | 29 ++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/ktnef.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 7ce3d4e712cf..ab6630e6c943 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -68,6 +68,7 @@ let
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
+    ktnef = callPackage ./ktnef.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
diff --git a/pkgs/desktops/kde-5/applications/ktnef.nix b/pkgs/desktops/kde-5/applications/ktnef.nix
new file mode 100644
index 000000000000..f4e812aa6f14
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/ktnef.nix
@@ -0,0 +1,29 @@
+{ ecm
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "ktnef";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdoctools
+    libical
+  ];
+}
