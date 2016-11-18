From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] kde5.kimap: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:25 +0000
Message-ID: <20531.patch.d7a76dab96cd@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/d7a76dab96cd460163a053ee2e022673165f19a6
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 pkgs/desktops/kde-5/applications/kimap.nix   | 27 ++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kimap.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 28d98a8f914e..e815b98f31dc 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -60,6 +60,7 @@ let
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
     kidentitymanagement = callPackage ./kidentitymanagement.nix {};
+    kimap = callPackage ./kimap.nix {};
     kmime = callPackage ./kmime.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kimap.nix b/pkgs/desktops/kde-5/applications/kimap.nix
new file mode 100644
index 000000000000..349d981ad2e2
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kimap.nix
@@ -0,0 +1,27 @@
+{ cyrus_sasl
+, ecm
+, kcoreaddons
+, kdeApp
+, ki18n
+, kio
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kimap";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcoreaddons
+    ki18n
+    kio
+    kmime
+  ];
+}
