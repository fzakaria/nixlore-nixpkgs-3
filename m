From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spacenavd: init at 0.6
Date: Fri, 15 Jan 2016 11:15:34 +0000
Message-ID: <12402.patch.9f70a1838545@nixpkgs.nixlore.dev>
In-Reply-To: <12402@nixpkgs.nixlore.dev>
References: <12402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12402/commits/9f70a18385452e1606951ef2eb20214fe6b4031a
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/spacenavd.nix | 31 +++++++++++++++++++
 pkgs/misc/drivers/spacenavd/default.nix       | 23 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/services/hardware/spacenavd.nix
 create mode 100644 pkgs/misc/drivers/spacenavd/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4f125b09afbf..7a7fe2166f08 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -167,6 +167,7 @@
   ./services/hardware/pcscd.nix
   ./services/hardware/pommed.nix
   ./services/hardware/sane.nix
+  ./services/hardware/spacenavd.nix
   ./services/hardware/tcsd.nix
   ./services/hardware/tlp.nix
   ./services/hardware/thinkfan.nix
diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
new file mode 100644
index 000000000000..9490ee2849ac
--- /dev/null
+++ b/nixos/modules/services/hardware/spacenavd.nix
@@ -0,0 +1,31 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.hardware.spacenavd;
+
+in {
+
+  options = {
+    hardware.spacenavd = {
+      enable = mkOption {
+        default = false;
+        description = ''
+          Whether to enable spacenavd to support 3DConnexion devices
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.spacenavd = {
+      description = "spacenavd";
+      after = [ "basic.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "forking";
+        ExecStart = "${pkgs.spacenavd}/bin/spacenavd";
+      };
+    };
+  };
+}
diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
new file mode 100644
index 000000000000..1866259fa095
--- /dev/null
+++ b/pkgs/misc/drivers/spacenavd/default.nix
@@ -0,0 +1,23 @@
+{stdenv, fetchurl, libX11}:
+
+stdenv.mkDerivation rec {
+  version = "0.6";
+  name = "spacenavd-${version}";
+
+  src = fetchurl {
+    url = "http://downloads.sourceforge.net/spacenav/${name}.tar.gz";
+    sha256 = "1ayhi06pv5lx36m5abwbib1wbs75svjkz92605cmkaf5jszh7ln2";
+  };
+
+  buildInputs = [ libX11 ];
+
+  configureFlags = [ "--disable-debug"];
+
+  meta = {
+    homepage = "http://spacenav.sourceforge.net/";
+    description = "A free, compatible alternative, to the proprietary 3Dconnexion device driver and SDK, for their 3D input devices (called 'space navigator', 'space pilot', 'space traveller', etc).";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.flosse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e36e4a64ae37..fff712bdc992 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7364,6 +7364,7 @@ let
   libspectre = callPackage ../development/libraries/libspectre { };
 
   libspnav = callPackage ../development/libraries/libspnav { };
+  spacenavd = callPackage ../misc/drivers/spacenavd { };
 
   libgsf = callPackage ../development/libraries/libgsf { };
 
