From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] kde5.kldap: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:33 +0000
Message-ID: <16537.patch.d7512d5c8e47@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/d7512d5c8e474e187c8d1f3d22bd596635acad60
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  3 ++-
 .../kde-5/applications-16.04/kldap.nix        | 25 +++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kldap.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index cd1207fbcd2d..8c7771deb0ae 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -60,8 +60,9 @@ let
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
     kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
-    kompare = callPackage ./kompare.nix {};
+    kldap = callPackage ./kldap.nix {};
     kmime = callPackage ./kmime.nix {};
+    kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
diff --git a/pkgs/desktops/kde-5/applications-16.04/kldap.nix b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
new file mode 100644
index 000000000000..f427fbf44b44
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
@@ -0,0 +1,25 @@
+{ cyrus_sasl
+, extra-cmake-modules
+, kcompletion
+, kdeApp
+, ki18n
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcompletion
+    ki18n
+    openldap
+  ];
+}
