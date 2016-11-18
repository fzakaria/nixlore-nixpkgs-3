From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] kde5.kholidays: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:11 +0000
Message-ID: <20531.patch.ec63016fdd72@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/ec63016fdd723fd16f31b3602d48044777b53b7e
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix   |  1 +
 pkgs/desktops/kde-5/applications/kholidays.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/kholidays.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index c3136b054bc9..c05e94fb67ff 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -50,6 +50,7 @@ let
     kdf = callPackage ./kdf.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
+    kholidays = callPackage ./kholidays.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
diff --git a/pkgs/desktops/kde-5/applications/kholidays.nix b/pkgs/desktops/kde-5/applications/kholidays.nix
new file mode 100644
index 000000000000..7156f570f432
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kholidays.nix
@@ -0,0 +1,15 @@
+{ ecm
+, kdeApp
+, lib
+, qtdeclarative
+}:
+
+kdeApp {
+  name = "kholidays";
+  meta = {
+    description = "Holiday calculation library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [ ecm qtdeclarative ];
+}
