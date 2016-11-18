From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] kde5.kpimtextedit: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:18 +0000
Message-ID: <20531.patch.f7f0af0711d0@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/f7f0af0711d09032c1d9b1a2a271501fe4cd411a
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../kde-5/applications/kpimtextedit.nix       | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kpimtextedit.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index b3276561a6e2..71eb56fe6228 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -55,6 +55,7 @@ let
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
     kholidays = callPackage ./kholidays.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kpimtextedit.nix b/pkgs/desktops/kde-5/applications/kpimtextedit.nix
new file mode 100644
index 000000000000..3164adbddb67
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kpimtextedit.nix
@@ -0,0 +1,32 @@
+{ extra-cmake-modules
+, grantlee
+, kcoreaddons
+, kdeApp
+, kdesignerplugin
+, kemoticons
+, kio
+, ktextwidgets
+, lib
+, sonnet
+}:
+
+kdeApp {
+  name = "kpimtextedit";
+  meta = {
+    description = "Advanced text editor which provide advanced html feature.";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    kcoreaddons
+    kdesignerplugin
+    kemoticons
+    kio
+    ktextwidgets
+    sonnet
+  ];
+}
