From: "Daniel Klein" <othercriteria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: init at 0.4.14
Date: Mon, 26 Feb 2018 03:49:17 +0000
Message-ID: <35609.patch.231bff0dbcdf@nixpkgs.nixlore.dev>
In-Reply-To: <35609@nixpkgs.nixlore.dev>
References: <35609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35609/commits/231bff0dbcdfa793e8829b7006ec6819ace1e150
X-GitHub-Login: othercriteria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well enough to launch Lutris GUI, and sync with Steam library,
although I can't get it to run external programs due to weird bash
issues.
---
 lib/maintainers.nix                       |  1 +
 pkgs/applications/misc/lutris/default.nix | 39 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/lutris/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0cc8fe522a21..316b514bfb05 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -520,6 +520,7 @@
   orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
   orivej = "Orivej Desh <orivej@gmx.fr>";
   osener = "Ozan Sener <ozan@ozansener.com>";
+  othercriteria = "Daniel Klein <othercriteria@gmail.com>";
   otwieracz = "Slawomir Gonet <slawek@otwiera.cz>";
   oxij = "Jan Malakhovski <oxij@oxij.org>";
   paholg = "Paho Lurie-Gregg <paho@paholg.com>";
diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
new file mode 100644
index 000000000000..4018a12fc1ff
--- /dev/null
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl,
+  python36,
+  gtk3, gobjectIntrospection, wrapGAppsHook }:
+
+let
+  version = "0.4.14";
+  name = "lutris-${version}";
+
+  inherit (python36.pkgs) buildPythonApplication pygobject3 pyxdg pyyaml evdev;
+
+in buildPythonApplication rec {
+  inherit version name;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  propagatedBuildInputs = [ gtk3 gobjectIntrospection pygobject3 pyxdg pyyaml evdev ];
+
+  # Fails otherwise, as it tries to write to $HOME.
+  doCheck = false;
+  
+  src = fetchurl {
+    url = "https://github.com/lutris/lutris/archive/v${version}.zip";
+    sha256 = "1yjd2nppv7m0sz8p0dpb731g6p7xvmya4zz0qpry82md1fljvwjg";
+  };
+
+  makeWrapperArgs = [
+    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
+    "--prefix XDG_DATA_DIRS : $out/share"
+    "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
+  ];
+
+  meta = {
+    description = "An open gaming platform for Linux.";
+    homepage = "https://lutris.net/";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.othercriteria ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8836db4d233e..d24c437d693a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16331,6 +16331,8 @@ with pkgs;
 
   lumail = callPackage ../applications/networking/mailreaders/lumail { };
 
+  lutris = callPackage ../applications/misc/lutris {};
+
   lv2bm = callPackage ../applications/audio/lv2bm { };
 
   lynx = callPackage ../applications/networking/browsers/lynx { };
