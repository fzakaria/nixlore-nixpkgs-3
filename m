From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] kde5.kalarmcal: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:20 +0000
Message-ID: <20531.patch.5a8ef25d8ee9@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/5a8ef25d8ee9ef57ea2bc3aaff2362a6a55ae88d
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../desktops/kde-5/applications/kalarmcal.nix | 36 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kalarmcal.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 65c082ef7966..37e2f24bb3b8 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -43,6 +43,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
+    kalarmcal = callPackage ./kalarmcal.nix {};
     kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
     kdenlive = callPackage ./kdenlive.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kalarmcal.nix b/pkgs/desktops/kde-5/applications/kalarmcal.nix
new file mode 100644
index 000000000000..dc261007ef79
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kalarmcal.nix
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
