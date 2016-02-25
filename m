From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] kde5.akonadi: init at 16.04
Date: Thu, 25 Feb 2016 21:27:09 +0000
Message-ID: <13462.patch.dfc6cb93e6e5@nixpkgs.nixlore.dev>
In-Reply-To: <13462@nixpkgs.nixlore.dev>
References: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462/commits/dfc6cb93e6e5234a8bbe1a4a5b2be2096c7b463e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications-16.04/akonadi.nix      | 36 +++++++++++++++++++
 .../kde-5/applications-16.04/default.nix      |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
new file mode 100644
index 000000000000..c434873e4659
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
@@ -0,0 +1,36 @@
+{ kdeApp
+, lib
+, extra-cmake-modules
+, kdoctools
+, makeQtWrapper
+, shared_mime_info
+}:
+
+kdeApp {
+  name = "akonadi";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeQtWrapper
+  ];
+
+  buildInputs = [
+    shared_mime_info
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
+
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = [ lib.maintainers.fridh ];
+  };
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index f9d65ac6d87d..96df496dca28 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -30,6 +30,7 @@ let
 
     kdelibs = callPackage ./kdelibs { inherit (pkgs) attica phonon; };
 
+    akonadi = callPackage ./akonadi.nix {};
     ark = callPackage ./ark.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
     dolphin = callPackage ./dolphin.nix {};
