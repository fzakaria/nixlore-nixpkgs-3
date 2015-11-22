From: "Alex Frank Adhyatma" <franksn@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] swm: init at 2015-07-07
Date: Sun, 22 Nov 2015 06:00:06 +0000
Message-ID: <11204.patch.ceebebd35fff@nixpkgs.nixlore.dev>
In-Reply-To: <11204@nixpkgs.nixlore.dev>
References: <11204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11204/commits/ceebebd35fff4a5b94fe548ac1e682ae48e6f0bc
X-GitHub-Login: franksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wmutils-opt: init at 2015-08-01
---
 lib/maintainers.nix                           |  1 +
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/swm.nix      | 25 +++++++++++++
 .../window-managers/swm/default.nix           | 36 +++++++++++++++++++
 pkgs/tools/X11/wmutils-opt/default.nix        | 23 ++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 6 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/swm.nix
 create mode 100644 pkgs/applications/window-managers/swm/default.nix
 create mode 100644 pkgs/tools/X11/wmutils-opt/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 5a49da4d6282..b06723b606fe 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -11,6 +11,7 @@
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   adev	   = "Adrien Devresse <adev@adev.name>";
+  afadhyatma = "Alexander Adhyatma <franksn@openmailbox.org>";
   aforemny = "Alexander Foremny <alexanderforemny@googlemail.com>";
   aflatter = "Alexander Flatter <flatter@fastmail.fm>";
   aherrmann = "Andreas Herrmann <andreash87@gmx.ch>";
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 31f42f5ffb9f..e089a94dddc8 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -21,6 +21,7 @@ in
     ./ratpoison.nix
     ./sawfish.nix
     ./stumpwm.nix
+    ./swm.nix
     ./spectrwm.nix
     ./twm.nix
     ./windowmaker.nix
diff --git a/nixos/modules/services/x11/window-managers/swm.nix b/nixos/modules/services/x11/window-managers/swm.nix
new file mode 100644
index 000000000000..423184d26948
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/swm.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.swm;
+in
+{
+  options = {
+    services.xserver.windowManager.swm.enable = mkEnableOption "swm";
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton
+      { name = "swm";
+        start =
+          ''
+            ${pkgs.sxhkd}/bin/sxhkd &
+            ${pkgs.swm}/bin/swm &
+            waitPID=$!
+          '';
+      };
+    environment.systemPackages = [ pkgs.swm ];
+  };
+}
diff --git a/pkgs/applications/window-managers/swm/default.nix b/pkgs/applications/window-managers/swm/default.nix
new file mode 100644
index 000000000000..cc63a50047eb
--- /dev/null
+++ b/pkgs/applications/window-managers/swm/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchgit, libxcb, wmutils-core }:
+
+let
+  version = "2015-07-07";
+in
+  stdenv.mkDerivation rec {
+    name = "swm-${version}";
+
+    src = fetchgit {
+      url = "https://github.com/dcat/swm";
+      rev = "151f81ea9fb1949905f405c5c372f25e9aede6fc";
+      sha256 = "04x8397vld038znaznv24ygng3rc8mj8l5mg286fv35fdvzswaz0";
+    };
+
+    buildInputs = [ libxcb ];
+
+    prePatch = ''
+      sed -i "s@/usr/local@$out@" config.mk
+    '';
+
+    buildPhase = ''
+      make PREFIX=$out
+    '';
+
+    installPhase = ''
+      make PREFIX=$out install
+    '';
+
+    meta = {
+      description = "Simple Window Manager";
+      homepage = http://github.com/dcat/swm;
+      maintainers = [ stdenv.lib.maintainers.afadhyatma ];
+      license = stdenv.lib.licenses.bsd2;
+      platforms = stdenv.lib.platforms.linux;
+    };
+  }
diff --git a/pkgs/tools/X11/wmutils-opt/default.nix b/pkgs/tools/X11/wmutils-opt/default.nix
new file mode 100644
index 000000000000..c83d8791e891
--- /dev/null
+++ b/pkgs/tools/X11/wmutils-opt/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchgit, libxcb }:
+
+stdenv.mkDerivation rec {
+  name = "wmutils-opt-${version}";
+  version = "2015-08-01";
+
+  src = fetchgit {
+    url = "git://github.com/wmutils/opt.git";
+    rev = "00fb88f80f2c42cdd664dc678430e77587cd392c";
+    sha256 = "0938dnx9ql0b91igw9j59grfcjhgn7s31pdvb1ixfs6w4d2g1kcr";
+  };
+
+  buildInputs = [ libxcb ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "Optional addons to wmutils";
+    homepage = https://github.com/wmutils/opt;
+    license = licenses.isc;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ff6c264934..7788f27b77a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13054,6 +13054,8 @@ let
 
   stp = callPackage ../applications/science/logic/stp {};
 
+  swm = callPackage ../applications/window-managers/swm {};
+
   stumpwm = callPackage ../applications/window-managers/stumpwm {
     sbcl = sbcl_1_2_5;
     lispPackages = lispPackagesFor (wrapLisp sbcl_1_2_5);
@@ -15459,6 +15461,8 @@ let
 
   wmutils-core = callPackage ../tools/X11/wmutils-core { };
 
+  wmutils-opt = callPackage ../tools/X11/wmutils-opt { };
+
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
   x2x = callPackage ../tools/X11/x2x { };
