From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] kde5.kldap: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:27 +0000
Message-ID: <20531.patch.53826ee24c63@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/53826ee24c6375fa18cd2c58797fd955b1b02c69
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/kldap.nix   | 33 ++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kldap.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 605e20e6dd72..7ce3d4e712cf 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -62,6 +62,7 @@ let
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
     kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
+    kldap = callPackage ./kldap.nix {};
     kmbox = callPackage ./kmbox.nix {};
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kldap.nix b/pkgs/desktops/kde-5/applications/kldap.nix
new file mode 100644
index 000000000000..5d42a69db2af
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kldap.nix
@@ -0,0 +1,33 @@
+{ cyrus_sasl
+, ecm
+, kcompletion
+, kdeApp
+, kdoctools
+, ki18n
+, kio
+, kmbox
+, kmime
+, lib
+, openldap
+}:
+
+kdeApp {
+  name = "kldap";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcompletion
+    kdoctools
+    ki18n
+    kio
+    kmbox
+    kmime
+    openldap
+  ];
+}
