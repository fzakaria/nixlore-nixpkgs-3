From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] kde5.kmime: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:31 +0000
Message-ID: <16537.patch.a9404b8b45f9@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/a9404b8b45f9d2f19fbfb0012098062f3ead8708
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  8 +++----
 .../kde-5/applications-16.04/kmime.nix        | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmime.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 662d318c280e..b16b1f33e5b2 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -40,18 +40,17 @@ let
       ffmpeg = pkgs.ffmpeg_2;
     };
     filelight = callPackage ./filelight.nix {};
-    grantleetheme = callPackage ./grantleetheme.nix {};
     gpgmepp = callPackage ./gpgmepp.nix {};
+    grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
-    kate = callPackage ./kate.nix {};
     kalarmcal = callPackage ./kalarmcal.nix {};
+    kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
     kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
     kcontacts = callPackage ./kcontacts {};
-    kdgantt2 = callPackage ./kdgantt2 {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kdgantt2 = callPackage ./kdgantt2.nix {};
@@ -59,10 +58,11 @@ let
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
-    kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
+    kmime = callPackage ./kmime.nix {};
     konsole = callPackage ./konsole.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmime.nix b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
new file mode 100644
index 000000000000..04db4127882a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
@@ -0,0 +1,21 @@
+{ extra-cmake-modules
+, kcodecs
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kmime";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcodecs
+    ki18n
+  ];
+}
