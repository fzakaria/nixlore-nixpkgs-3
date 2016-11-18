From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] kde5.kmime: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:24 +0000
Message-ID: <20531.patch.fedf4e5b983d@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/fedf4e5b983df9fec4f8dcf56583e52e2b846971
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/kmime.nix   | 21 ++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kmime.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 1a37b5dca61e..28d98a8f914e 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -60,6 +60,7 @@ let
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
+    kmime = callPackage ./kmime.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kmime.nix b/pkgs/desktops/kde-5/applications/kmime.nix
new file mode 100644
index 000000000000..2a223de2dcb0
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kmime.nix
@@ -0,0 +1,21 @@
+{ ecm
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
+    ecm
+  ];
+  buildInputs = [
+    kcodecs
+    ki18n
+  ];
+}
