From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] kde5.akonadi: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:23 +0000
Message-ID: <16537.patch.917cbdaf2cbf@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/917cbdaf2cbf1390fb66bbc77fe6fb786cd19b13
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/akonadi.nix      | 44 +++++++++++++++++++
 .../kde-5/applications-16.04/default.nix      |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
new file mode 100644
index 000000000000..083346963164
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
@@ -0,0 +1,44 @@
+{ boost
+, extra-cmake-modules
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
+    extra-cmake-modules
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 11f94b3244be..db627fc731f1 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -31,6 +31,7 @@ let
 
     kdelibs = callPackage ./kdelibs { inherit (pkgs) attica phonon; };
 
+    akonadi = callPackage ./akonadi.nix {};
     ark = callPackage ./ark/default.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
     dolphin = callPackage ./dolphin.nix {};
