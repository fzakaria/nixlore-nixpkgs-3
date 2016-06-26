From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] kde5.grantleetheme: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:24 +0000
Message-ID: <16537.patch.3e28efa800dd@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/3e28efa800dd501aa21f728c5eaa1e2988b169a3
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../applications-16.04/grantleetheme.nix      | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index db627fc731f1..739cf4049bfd 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -40,6 +40,7 @@ let
       ffmpeg = pkgs.ffmpeg_2;
     };
     filelight = callPackage ./filelight.nix {};
+    grantleetheme = callPackage ./grantleetheme.nix {};
     gpgmepp = callPackage ./gpgmepp.nix {};
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix b/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix
new file mode 100644
index 000000000000..109170e0f14c
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix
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
