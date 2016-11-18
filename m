From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] kde5.kidentitymanagement: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:19 +0000
Message-ID: <20531.patch.3171b840bb2d@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/3171b840bb2df13ed26f82d0e5db9b91291b7229
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../applications/kidentitymanagement.nix      | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kidentitymanagement.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 71eb56fe6228..65c082ef7966 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -55,6 +55,7 @@ let
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
+    kidentitymanagement = callPackage ./kidentitymanagement.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kidentitymanagement.nix b/pkgs/desktops/kde-5/applications/kidentitymanagement.nix
new file mode 100644
index 000000000000..6035f9264bea
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kidentitymanagement.nix
@@ -0,0 +1,32 @@
+{ extra-cmake-modules
+, kcompletion
+, kcoreaddons
+, kdeApp
+, kemoticons
+, kio
+, kpimtextedit
+, ktextwidgets
+, kxmlgui
+, lib
+}:
+
+kdeApp {
+  name = "kidentitymanagement";
+  meta = {
+    description = "Manage PIM identity";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcompletion
+    kcoreaddons
+    kemoticons
+    kio
+    kpimtextedit
+    ktextwidgets
+    kxmlgui
+  ];
+}
