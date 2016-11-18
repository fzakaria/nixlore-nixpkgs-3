From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] kde5.akonadi: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:15 +0000
Message-ID: <20531.patch.b36925df899a@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/b36925df899aa338cd465b093dc44c521ae51c09
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/akonadi.nix | 44 ++++++++++++++++++++
 pkgs/desktops/kde-5/applications/default.nix |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi.nix

diff --git a/pkgs/desktops/kde-5/applications/akonadi.nix b/pkgs/desktops/kde-5/applications/akonadi.nix
new file mode 100644
index 000000000000..d525e0110e71
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi.nix
@@ -0,0 +1,44 @@
+{ boost
+, ecm
+, kdeApp
+, kdesignerplugin
+, kitemmodels
+, lib
+, makeQtWrapper
+, mariadb
+, postgresql
+, shared_mime_info
+}:
+
+kdeApp {
+  name = "akonadi";
+  meta = {
+    description = "KDE PIM Storage Service";
+    license = with lib.licenses; [ gpl2 ];
+    homepage = http://pim.kde.org/akonadi;
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+    makeQtWrapper
+  ];
+  buildInputs = [
+    boost
+    kdesignerplugin
+    kitemmodels
+  ];
+  propagatedBuildInputs = [
+    mariadb
+    postgresql
+  ];
+
+  postInstall = ''
+    wrapQtProgram "$out/bin/akonadi_agent_launcher"
+    wrapQtProgram "$out/bin/akonadi_agent_server"
+    wrapQtProgram "$out/bin/akonadi_control"
+    wrapQtProgram "$out/bin/akonadi_rds"
+    wrapQtProgram "$out/bin/akonadictl"
+    wrapQtProgram "$out/bin/akonadiserver"
+    wrapQtProgram "$out/bin/asapcat"
+  '';
+}
diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index e2cdf9103b72..7c12c54c1b5d 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -31,6 +31,7 @@ let
       inherit (pkgs) attica phonon;
     };
 
+    akonadi = callPackage ./akonadi.nix {};
     ark = callPackage ./ark/default.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
     dolphin = callPackage ./dolphin.nix {};
