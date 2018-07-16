From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undervolt: init at 0.2.5
Date: Mon, 16 Jul 2018 02:28:22 +0000
Message-ID: <43597.patch.f9a6c659b0e7@nixpkgs.nixlore.dev>
In-Reply-To: <43597@nixpkgs.nixlore.dev>
References: <43597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43597/commits/f9a6c659b0e7c29356a05b2ede7e45624defc729
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/undervolt.nix | 93 +++++++++++++++++++
 pkgs/tools/misc/undervolt/default.nix         | 25 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 121 insertions(+)
 create mode 100644 nixos/modules/services/hardware/undervolt.nix
 create mode 100644 pkgs/tools/misc/undervolt/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 988693d924bf..c429e40e11ee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -275,6 +275,7 @@
   ./services/hardware/u2f.nix
   ./services/hardware/udev.nix
   ./services/hardware/udisks2.nix
+  ./services/hardware/undervolt.nix
   ./services/hardware/upower.nix
   ./services/hardware/usbmuxd.nix
   ./services/hardware/thermald.nix
diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
new file mode 100644
index 000000000000..a28ca695174c
--- /dev/null
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -0,0 +1,93 @@
+{ lib, pkgs, config, ... }:
+
+with lib;
+let
+  cfg = config.powerManagement.undervolt;
+in {
+  options = {
+    powerManagement = {
+      undervolt = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to enable the undervolt daemon.
+          '';
+        };
+
+        core = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Core offset (mV)
+          '';
+        };
+
+        cache = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Cache offset (mV)
+          '';
+        };
+
+        analogio = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Analogio offset (mV)
+          '';
+        };
+
+        uncore = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Uncore offset (mV)
+          '';
+        };
+
+        gpu = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Gpu offset (mV)
+          '';
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = with pkgs; [
+        undervolt
+      ];
+    };
+
+    systemd = {
+      services = {
+        undervolt = {
+          after = [
+            "suspend.target"
+            "hibernate.target"
+            "hybrid-sleep.target"
+          ];
+          description = "Intel undervolting";
+          enable = true;
+          serviceConfig = {
+            ExecStart = ''
+              ${pkgs.undervolt}/bin/undervolt --core ${toString cfg.core} --cache ${toString cfg.cache} --analogio ${toString cfg.analogio} --uncore ${toString cfg.uncore} --gpu ${toString cfg.gpu}
+            '';
+          };
+          wantedBy = [
+            "suspend.target"
+            "hibernate.target"
+            "hybrid-sleep.target"
+            "multi-user.target"
+          ];
+        };
+      };
+    };
+  };
+}
diff --git a/pkgs/tools/misc/undervolt/default.nix b/pkgs/tools/misc/undervolt/default.nix
new file mode 100644
index 000000000000..dc333db67e65
--- /dev/null
+++ b/pkgs/tools/misc/undervolt/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, buildPythonApplication }:
+
+buildPythonApplication rec {
+  pname = "undervolt";
+  version = "0.2.5";
+
+  src = fetchFromGitHub rec {
+    owner = "georgewhewell";
+    repo = pname;
+    rev = version;
+    sha256 = "0saqd8qs3c39bsjnm6yw1l90ns9jrvnbrgygw17bnylz2vcw1ml7";
+  };
+
+  meta = with stdenv.lib; {
+    description = ''
+      Undervolt Intel CPUs under Linux
+    '';
+    homepage = https://github.com/georgewhewell/undervolt;
+    platforms = platforms.linux;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [
+      eadwu
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9880be0eec0..94e198e6780b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18620,6 +18620,8 @@ with pkgs;
 
   udocker = pythonPackages.callPackage ../tools/virtualization/udocker { };
 
+  undervolt = pythonPackages.callPackage ../tools/misc/undervolt { };
+
   unigine-valley = callPackage ../applications/graphics/unigine-valley { };
 
   inherit (ocamlPackages) unison;
