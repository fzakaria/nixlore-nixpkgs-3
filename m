From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] kde5.syndication: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:19 +0000
Message-ID: <16537.patch.1f65400fd4e1@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/1f65400fd4e17963c8b75a42d1a7829d25fa2282
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/default.nix      |  1 +
 .../kde-5/applications-16.04/syndication.nix  | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/syndication.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 0db0c72a6f18..dc2ebe8dc867 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -58,6 +58,7 @@ let
     okular = callPackage ./okular.nix {};
     print-manager = callPackage ./print-manager.nix {};
     spectacle = callPackage ./spectacle.nix {};
+    syndication = callPackage ./syndication.nix {};
 
     l10n = pkgs.recurseIntoAttrs (import ./l10n.nix { inherit callPackage lib pkgs; });
   };
diff --git a/pkgs/desktops/kde-5/applications-16.04/syndication.nix b/pkgs/desktops/kde-5/applications-16.04/syndication.nix
new file mode 100644
index 000000000000..cd90dfe382db
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/syndication.nix
@@ -0,0 +1,20 @@
+{ extra-cmake-modules
+, kdeApp
+, kio
+, lib
+}:
+
+kdeApp {
+  name = "syndication";
+  meta = {
+    description = "An RSS/Atom parser library";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kio
+  ];
+}
