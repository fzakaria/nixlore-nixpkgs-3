From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handheld-daemon: rename to hhd
Date: Fri, 25 Dec 2026 17:29:58 +0000
Message-ID: <607314.patch.3f3b64d3402d@nixpkgs.nixlore.dev>
In-Reply-To: <607314@nixpkgs.nixlore.dev>
References: <607314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607314/commits/3f3b64d3402da022bd104cccadf0ae2f435355e3
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/handheld-daemon.nix     |   2 +-
 .../0001-remove-selinux-fixes.patch           |  37 ------
 pkgs/by-name/ha/handheld-daemon/package.nix   | 120 ------------------
 .../hh/hhd/0001-remove-selinux-fixes.patch    |  37 ++++++
 pkgs/by-name/hh/hhd/package.nix               | 120 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 6 files changed, 159 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/by-name/ha/handheld-daemon/0001-remove-selinux-fixes.patch
 delete mode 100644 pkgs/by-name/ha/handheld-daemon/package.nix
 create mode 100644 pkgs/by-name/hh/hhd/0001-remove-selinux-fixes.patch
 create mode 100644 pkgs/by-name/hh/hhd/package.nix

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index 35c5840ca300..105f2347a527 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -19,7 +19,7 @@ in
   ];
   options.services.handheld-daemon = {
     enable = mkEnableOption "Handheld Daemon";
-    package = mkPackageOption pkgs "handheld-daemon" { };
+    package = mkPackageOption pkgs "hhd" { };
 
     ui = {
       enable = mkEnableOption "Handheld Daemon UI";
diff --git a/pkgs/by-name/ha/handheld-daemon/0001-remove-selinux-fixes.patch b/pkgs/by-name/ha/handheld-daemon/0001-remove-selinux-fixes.patch
deleted file mode 100644
index 2fe3ae78a1a4..000000000000
--- a/pkgs/by-name/ha/handheld-daemon/0001-remove-selinux-fixes.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/src/hhd/plugins/power/power.py b/src/hhd/plugins/power/power.py
-index 5ece857..be41542 100644
---- a/src/hhd/plugins/power/power.py
-+++ b/src/hhd/plugins/power/power.py
-@@ -79,12 +79,6 @@ def create_subvol():
-         )
-         return
- 
--    # Fixup selinux for swap
--    subprocess.run(
--        ["semanage", "fcontext", "-a", "-t", "var_t", HHD_SWAP_SUBVOL],
--    )
--    subprocess.run(["restorecon", HHD_SWAP_SUBVOL])
--
-     logger.info(f"Creating swap subvolume {HHD_SWAP_SUBVOL}")
-     os.system(f"btrfs subvolume create {HHD_SWAP_SUBVOL}")
- 
-@@ -153,19 +147,6 @@ def create_temporary_swap():
-         subprocess.run(["chmod", "600", HHD_SWAP_FILE], check=True)
-         subprocess.run(["mkswap", HHD_SWAP_FILE], check=True)
- 
--    # Fixup selinux for swap
--    subprocess.run(
--        [
--            "semanage",
--            "fcontext",
--            "-a",
--            "-t",
--            "swapfile_t",
--            HHD_SWAP_FILE,
--        ],
--    )
--    subprocess.run(["restorecon", HHD_SWAP_FILE])
--
-     # Enable swap
-     subprocess.run(["swapon", HHD_SWAP_FILE], check=True)
- 
diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
deleted file mode 100644
index 629c07c945d8..000000000000
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-
-  # dependencies
-  systemd,
-  hidapi,
-  coreutils,
-  kmod,
-  efibootmgr,
-  dbus,
-  lsof,
-  btrfs-progs,
-  util-linux,
-}:
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "handheld-daemon";
-  version = "4.1.12";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "hhd-dev";
-    repo = "hhd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Cv6kDrPm8AIB+JleZ8e17NF3EX+lOFk4Ndc1eJO3J8Y=";
-  };
-
-  # Handheld-daemon runs some selinux-related utils which are not in nixpkgs.
-  # NixOS doesn't support selinux so we can safely remove them
-  patches = [ ./0001-remove-selinux-fixes.patch ];
-
-  # This package relies on several programs expected to be on the user's PATH.
-  # We take a more reproducible approach by patching the absolute path to each of these required
-  # binaries.
-  postPatch = ''
-    substituteInPlace src/hhd/controller/lib/hid.py \
-      --replace-fail "libhidapi" "${lib.getLib hidapi}/lib/libhidapi"
-
-    substituteInPlace src/hhd/controller/lib/hide.py \
-      --replace-fail "/bin/chmod" "${lib.getExe' coreutils "chmod"}" \
-      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
-
-    substituteInPlace src/hhd/controller/physical/evdev.py \
-      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
-
-    substituteInPlace src/hhd/controller/physical/imu.py \
-      --replace-fail '"modprobe' '"${lib.getExe' kmod "modprobe"}'
-
-    substituteInPlace src/hhd/plugins/power/power.py \
-      --replace-fail '"efibootmgr"' '"${lib.getExe' efibootmgr "id"}"' \
-      --replace-fail '"systemctl' '"${lib.getExe' systemd "systemctl"}' \
-      --replace-fail '"stat"' '"${lib.getExe' coreutils "stat"}"' \
-      --replace-fail '"swapon"' '"${lib.getExe' util-linux "swapon"}"' \
-      --replace-fail '"swapoff"' '"${lib.getExe' util-linux "swapoff"}"' \
-      --replace-fail '"fallocate"' '"${lib.getExe' util-linux "fallocate"}"' \
-      --replace-fail '"chmod"' '"${lib.getExe' coreutils "chmod"}"' \
-      --replace-fail '"mkswap"' '"${lib.getExe' util-linux "mkswap"}"' \
-      --replace-fail '"btrfs",' '"${lib.getExe' btrfs-progs "btrfs"}",'
-
-    substituteInPlace src/hhd/device/oxp/serial.py \
-      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
-
-    substituteInPlace src/hhd/plugins/overlay/systemd.py \
-      --replace-fail "dbus-monitor" "${lib.getExe' dbus "dbus-monitor"}" \
-      --replace-fail "systemd-inhibit" "${lib.getExe' systemd "systemd-inhibit"}"
-
-    substituteInPlace src/hhd/plugins/overlay/x11.py \
-      --replace-fail "lsof" "${lib.getExe lsof}"
-
-    substituteInPlace src/hhd/plugins/plugin.py \
-      --replace-fail '"id"' '"${lib.getExe' coreutils "id"}"'
-
-    substituteInPlace usr/lib/udev/rules.d/83-hhd.rules \
-      --replace-fail '/bin/chmod' '${lib.getExe' coreutils "chmod"}'
-
-    substituteInPlace src/adjustor/core/acpi.py \
-      --replace-fail '"modprobe"' '"${lib.getExe' kmod "modprobe"}"'
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    evdev
-    pyserial
-    pyyaml
-    rich
-    python-xlib
-    pyroute2
-    pygobject3
-    dbus-python
-  ];
-
-  # This package doesn't have upstream tests.
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "hhd"
-    "adjustor"
-  ];
-
-  postInstall = ''
-    install -Dm644 usr/lib/udev/rules.d/83-hhd.rules -t $out/lib/udev/rules.d/
-    install -Dm644 usr/lib/udev/hwdb.d/83-hhd.hwdb -t $out/lib/udev/hwdb.d/
-  '';
-
-  meta = {
-    homepage = "https://github.com/hhd-dev/hhd/";
-    description = "Linux support for handheld gaming devices like the Legion Go, ROG Ally, and GPD Win";
-    platforms = lib.platforms.linux;
-    changelog = "https://github.com/hhd-dev/hhd/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [
-      toast
-    ];
-    mainProgram = "hhd";
-  };
-})
diff --git a/pkgs/by-name/hh/hhd/0001-remove-selinux-fixes.patch b/pkgs/by-name/hh/hhd/0001-remove-selinux-fixes.patch
new file mode 100644
index 000000000000..2fe3ae78a1a4
--- /dev/null
+++ b/pkgs/by-name/hh/hhd/0001-remove-selinux-fixes.patch
@@ -0,0 +1,37 @@
+diff --git a/src/hhd/plugins/power/power.py b/src/hhd/plugins/power/power.py
+index 5ece857..be41542 100644
+--- a/src/hhd/plugins/power/power.py
++++ b/src/hhd/plugins/power/power.py
+@@ -79,12 +79,6 @@ def create_subvol():
+         )
+         return
+ 
+-    # Fixup selinux for swap
+-    subprocess.run(
+-        ["semanage", "fcontext", "-a", "-t", "var_t", HHD_SWAP_SUBVOL],
+-    )
+-    subprocess.run(["restorecon", HHD_SWAP_SUBVOL])
+-
+     logger.info(f"Creating swap subvolume {HHD_SWAP_SUBVOL}")
+     os.system(f"btrfs subvolume create {HHD_SWAP_SUBVOL}")
+ 
+@@ -153,19 +147,6 @@ def create_temporary_swap():
+         subprocess.run(["chmod", "600", HHD_SWAP_FILE], check=True)
+         subprocess.run(["mkswap", HHD_SWAP_FILE], check=True)
+ 
+-    # Fixup selinux for swap
+-    subprocess.run(
+-        [
+-            "semanage",
+-            "fcontext",
+-            "-a",
+-            "-t",
+-            "swapfile_t",
+-            HHD_SWAP_FILE,
+-        ],
+-    )
+-    subprocess.run(["restorecon", HHD_SWAP_FILE])
+-
+     # Enable swap
+     subprocess.run(["swapon", HHD_SWAP_FILE], check=True)
+ 
diff --git a/pkgs/by-name/hh/hhd/package.nix b/pkgs/by-name/hh/hhd/package.nix
new file mode 100644
index 000000000000..c72468dd9f1d
--- /dev/null
+++ b/pkgs/by-name/hh/hhd/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # dependencies
+  systemd,
+  hidapi,
+  coreutils,
+  kmod,
+  efibootmgr,
+  dbus,
+  lsof,
+  btrfs-progs,
+  util-linux,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "hhd";
+  version = "4.1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hhd-dev";
+    repo = "hhd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cv6kDrPm8AIB+JleZ8e17NF3EX+lOFk4Ndc1eJO3J8Y=";
+  };
+
+  # Handheld-daemon runs some selinux-related utils which are not in nixpkgs.
+  # NixOS doesn't support selinux so we can safely remove them
+  patches = [ ./0001-remove-selinux-fixes.patch ];
+
+  # This package relies on several programs expected to be on the user's PATH.
+  # We take a more reproducible approach by patching the absolute path to each of these required
+  # binaries.
+  postPatch = ''
+    substituteInPlace src/hhd/controller/lib/hid.py \
+      --replace-fail "libhidapi" "${lib.getLib hidapi}/lib/libhidapi"
+
+    substituteInPlace src/hhd/controller/lib/hide.py \
+      --replace-fail "/bin/chmod" "${lib.getExe' coreutils "chmod"}" \
+      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
+
+    substituteInPlace src/hhd/controller/physical/evdev.py \
+      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
+
+    substituteInPlace src/hhd/controller/physical/imu.py \
+      --replace-fail '"modprobe' '"${lib.getExe' kmod "modprobe"}'
+
+    substituteInPlace src/hhd/plugins/power/power.py \
+      --replace-fail '"efibootmgr"' '"${lib.getExe' efibootmgr "id"}"' \
+      --replace-fail '"systemctl' '"${lib.getExe' systemd "systemctl"}' \
+      --replace-fail '"stat"' '"${lib.getExe' coreutils "stat"}"' \
+      --replace-fail '"swapon"' '"${lib.getExe' util-linux "swapon"}"' \
+      --replace-fail '"swapoff"' '"${lib.getExe' util-linux "swapoff"}"' \
+      --replace-fail '"fallocate"' '"${lib.getExe' util-linux "fallocate"}"' \
+      --replace-fail '"chmod"' '"${lib.getExe' coreutils "chmod"}"' \
+      --replace-fail '"mkswap"' '"${lib.getExe' util-linux "mkswap"}"' \
+      --replace-fail '"btrfs",' '"${lib.getExe' btrfs-progs "btrfs"}",'
+
+    substituteInPlace src/hhd/device/oxp/serial.py \
+      --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
+
+    substituteInPlace src/hhd/plugins/overlay/systemd.py \
+      --replace-fail "dbus-monitor" "${lib.getExe' dbus "dbus-monitor"}" \
+      --replace-fail "systemd-inhibit" "${lib.getExe' systemd "systemd-inhibit"}"
+
+    substituteInPlace src/hhd/plugins/overlay/x11.py \
+      --replace-fail "lsof" "${lib.getExe lsof}"
+
+    substituteInPlace src/hhd/plugins/plugin.py \
+      --replace-fail '"id"' '"${lib.getExe' coreutils "id"}"'
+
+    substituteInPlace usr/lib/udev/rules.d/83-hhd.rules \
+      --replace-fail '/bin/chmod' '${lib.getExe' coreutils "chmod"}'
+
+    substituteInPlace src/adjustor/core/acpi.py \
+      --replace-fail '"modprobe"' '"${lib.getExe' kmod "modprobe"}"'
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    evdev
+    pyserial
+    pyyaml
+    rich
+    python-xlib
+    pyroute2
+    pygobject3
+    dbus-python
+  ];
+
+  # This package doesn't have upstream tests.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "hhd"
+    "adjustor"
+  ];
+
+  postInstall = ''
+    install -Dm644 usr/lib/udev/rules.d/83-hhd.rules -t $out/lib/udev/rules.d/
+    install -Dm644 usr/lib/udev/hwdb.d/83-hhd.hwdb -t $out/lib/udev/hwdb.d/
+  '';
+
+  meta = {
+    homepage = "https://github.com/hhd-dev/hhd/";
+    description = "Linux support for handheld gaming devices like the Legion Go, ROG Ally, and GPD Win";
+    platforms = lib.platforms.linux;
+    changelog = "https://github.com/hhd-dev/hhd/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      toast
+    ];
+    mainProgram = "hhd";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd0586d42c3f..366f06f0e9f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1278,6 +1278,7 @@ mapAliases {
   gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
   hamsket = throw "hamsket is no longer actively maintained by upstream"; # Added 2026-10-26
+  handheld-daemon = warnAlias "handheld-daemon has been renamed to 'hhd'"; # Added 2026-12-25
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   hasmail = throw "'hasmail' has been removed, as the GTK 2 project is no longer maintained upstream."; # Added 2026-05-22
   haste-server = throw "'haste-server' has been removed because the upstream repository was deleted."; # Added 2026-08-31
