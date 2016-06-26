From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] kde5.kalarmcal: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:27 +0000
Message-ID: <16537.patch.7925a8c4cbc4@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/7925a8c4cbc423d90083a790e3309b046a4254b8
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/kalarmcal.nix    | 36 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 9a3fba0948bc..fc43be7b57ca 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -44,6 +44,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     gwenview = callPackage ./gwenview.nix {};
     kate = callPackage ./kate.nix {};
+    kalarmcal = callPackage ./kalarmcal.nix {};
     kblog = callPackage ./kblog.nix {};
     kcalc = callPackage ./kcalc.nix {};
     kcalcore = callPackage ./kcalcore.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix b/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix
new file mode 100644
index 000000000000..dc261007ef79
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix
@@ -0,0 +1,36 @@
+{ akonadi
+, boost
+, extra-cmake-modules
+, kcalcore
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kholidays
+, kidentitymanagement
+, kpimtextedit
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kalarmcal";
+  meta = {
+    description = "The KAlarm client library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    kcalcore
+    kdelibs4support
+    kdoctools
+    kholidays
+    kidentitymanagement
+    kpimtextedit
+    libical
+  ];
+}
