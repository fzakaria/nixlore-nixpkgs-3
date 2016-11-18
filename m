From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] kde5.syndication: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:12 +0000
Message-ID: <20531.patch.919b2be72bed@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/919b2be72beda823c1bd5c4a6ed1df66089702f3
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/default.nix  |  1 +
 .../kde-5/applications/syndication.nix        | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/syndication.nix

diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index c05e94fb67ff..0e903a9caef3 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -61,6 +61,7 @@ let
     okular = callPackage ./okular.nix {};
     print-manager = callPackage ./print-manager.nix {};
     spectacle = callPackage ./spectacle.nix {};
+    syndication = callPackage ./syndication.nix {};
 
     l10n = pkgs.recurseIntoAttrs (import ./l10n.nix { inherit callPackage lib pkgs; });
 
diff --git a/pkgs/desktops/kde-5/applications/syndication.nix b/pkgs/desktops/kde-5/applications/syndication.nix
new file mode 100644
index 000000000000..b68c6b6ef912
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/syndication.nix
@@ -0,0 +1,20 @@
+{ ecm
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
+    ecm
+  ];
+  buildInputs = [
+    kio
+  ];
+}
