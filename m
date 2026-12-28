From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] walinuxagent: rename from waagent, fix build
Date: Mon, 28 Dec 2026 15:41:14 +0000
Message-ID: <608544.patch.31d01d611068@nixpkgs.nixlore.dev>
In-Reply-To: <608544@nixpkgs.nixlore.dev>
References: <608544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608544/commits/31d01d6110684d9b172d557018def8cdadff356d
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Oh My Pi (Claude Opus 5.6)
---
 nixos/modules/virtualisation/waagent.nix      |  6 +-
 .../wa/waagent/dont-configure-sshd.patch      | 23 -----
 pkgs/by-name/wa/waagent/package.nix           | 96 -------------------
 .../wa/walinuxagent/dont-configure-sshd.patch | 23 +++++
 pkgs/by-name/wa/walinuxagent/package.nix      | 96 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 123 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waagent/dont-configure-sshd.patch
 delete mode 100644 pkgs/by-name/wa/waagent/package.nix
 create mode 100644 pkgs/by-name/wa/walinuxagent/dont-configure-sshd.patch
 create mode 100644 pkgs/by-name/wa/walinuxagent/package.nix

diff --git a/nixos/modules/virtualisation/waagent.nix b/nixos/modules/virtualisation/waagent.nix
index 83113c1902df..7020dbc72b06 100644
--- a/nixos/modules/virtualisation/waagent.nix
+++ b/nixos/modules/virtualisation/waagent.nix
@@ -242,7 +242,7 @@ in
   options.services.waagent = {
     enable = lib.mkEnableOption "Windows Azure Linux Agent";
 
-    package = lib.mkPackageOption pkgs "waagent" { };
+    package = lib.mkPackageOption pkgs "walinuxagent" { };
 
     extraPackages = lib.mkOption {
       default = [ ];
@@ -273,11 +273,11 @@ in
     boot.initrd.kernelModules = [ "ata_piix" ];
     networking.firewall.allowedUDPPorts = [ 68 ];
 
-    services.udev.packages = with pkgs; [ waagent ];
+    services.udev.packages = with pkgs; [ walinuxagent ];
 
     boot.initrd.services.udev = with pkgs; {
       # Provide waagent-shipped udev rules in initrd too.
-      packages = [ waagent ];
+      packages = [ walinuxagent ];
       # udev rules shell out to chmod, cut and readlink, which are all
       # provided by pkgs.coreutils, which is in services.udev.path, but not
       # boot.initrd.services.udev.binPackages.
diff --git a/pkgs/by-name/wa/waagent/dont-configure-sshd.patch b/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
deleted file mode 100644
index 1244e9fc2a9c..000000000000
--- a/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 383e7c826906baedcd12ae7c20a4a5d4b32b104a Mon Sep 17 00:00:00 2001
-From: "Yang, Bo" <bo@preemo.io>
-Date: Wed, 8 Nov 2023 23:08:07 +0000
-Subject: [PATCH] Don't configure sshd
-
----
- azurelinuxagent/pa/provision/default.py | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/azurelinuxagent/pa/provision/default.py b/azurelinuxagent/pa/provision/default.py
-index 91fe04edab..48edf01490 100644
---- a/azurelinuxagent/pa/provision/default.py
-+++ b/azurelinuxagent/pa/provision/default.py
-@@ -238,9 +238,6 @@ def config_user_account(self, ovfenv):
-         self.osutil.conf_sudoer(ovfenv.username,
-                                 nopasswd=ovfenv.user_password is None)
- 
--        logger.info("Configure sshd")
--        self.osutil.conf_sshd(ovfenv.disable_ssh_password_auth)
--
-         self._download_ssh_keys_if_needed(ovfenv)
-         self.deploy_ssh_pubkeys(ovfenv)
-         self.deploy_ssh_keypairs(ovfenv)
diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
deleted file mode 100644
index 90e97552a005..000000000000
--- a/pkgs/by-name/wa/waagent/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  coreutils,
-  fetchFromGitHub,
-  lib,
-  python312,
-  bash,
-  openssl,
-  nixosTests,
-  udevCheckHook,
-}:
-
-let
-  python = python312;
-
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "waagent";
-  version = "2.16.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "WALinuxAgent";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fzApVEDuxpQOxOe2MvNvzzlJefpc+HZeXSZstWEC7i0=";
-  };
-  patches = [
-    # Suppress the following error when waagent tries to configure sshd:
-    # Read-only file system: '/etc/ssh/sshd_config'
-    ./dont-configure-sshd.patch
-  ];
-
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  # Replace tools used in udev rules with their full path and ensure they are present.
-  postPatch = ''
-    substituteInPlace config/66-azure-storage.rules \
-      --replace-fail readlink '${coreutils}/bin/readlink' \
-      --replace-fail cut '${coreutils}/bin/cut' \
-      --replace-fail '/bin/sh' '${bash}/bin/sh'
-    substituteInPlace config/99-azure-product-uuid.rules \
-      --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'
-    substituteInPlace azurelinuxagent/common/conf.py \
-      --replace-fail '/usr/bin/openssl' '${openssl}/bin/openssl'
-  '';
-
-  build-system = with python.pkgs; [ setuptools ];
-
-  dependencies = with python.pkgs; [ distro ];
-
-  # The udev rules are placed to the wrong place.
-  # Move them to their default location.
-  # Keep $out/${python.sitePackages}/usr/sbin/waagent where it is.
-  # waagent re-executes itself in UpdateHandler.run_latest, even if autoupdate
-  # is disabled, manually spawning a python interprever with argv0.
-  # We can't use the default python program wrapping mechanism, as it uses
-  # wrapProgram which doesn't support --argv0.
-  # So instead we make our own wrapper in $out/bin/waagent, setting PATH and
-  # PYTHONPATH.
-  # PATH contains our PYTHON, and PYTHONPATH stays set, so this should somewhat
-  # still work.
-  preFixup = ''
-    mv $out/${python.sitePackages}/etc $out/
-
-    buildPythonPath
-
-    mkdir -p $out/bin
-    makeWrapper $out/${python.sitePackages}/usr/sbin/waagent $out/bin/waagent \
-      --set PYTHONPATH $PYTHONPATH \
-      --prefix PATH : $program_PATH \
-      --argv0 $out/${python.sitePackages}/usr/sbin/waagent
-  '';
-
-  dontWrapPythonPrograms = false;
-
-  passthru.tests = {
-    inherit (nixosTests) waagent;
-  };
-
-  meta = {
-    description = "Microsoft Azure Linux Agent (waagent)";
-    mainProgram = "waagent";
-    longDescription = ''
-      The Microsoft Azure Linux Agent (waagent)
-      manages Linux provisioning and VM interaction with the Azure
-      Fabric Controller'';
-    homepage = "https://github.com/Azure/WALinuxAgent";
-    maintainers = with lib.maintainers; [ codgician ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/wa/walinuxagent/dont-configure-sshd.patch b/pkgs/by-name/wa/walinuxagent/dont-configure-sshd.patch
new file mode 100644
index 000000000000..1244e9fc2a9c
--- /dev/null
+++ b/pkgs/by-name/wa/walinuxagent/dont-configure-sshd.patch
@@ -0,0 +1,23 @@
+From 383e7c826906baedcd12ae7c20a4a5d4b32b104a Mon Sep 17 00:00:00 2001
+From: "Yang, Bo" <bo@preemo.io>
+Date: Wed, 8 Nov 2023 23:08:07 +0000
+Subject: [PATCH] Don't configure sshd
+
+---
+ azurelinuxagent/pa/provision/default.py | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/azurelinuxagent/pa/provision/default.py b/azurelinuxagent/pa/provision/default.py
+index 91fe04edab..48edf01490 100644
+--- a/azurelinuxagent/pa/provision/default.py
++++ b/azurelinuxagent/pa/provision/default.py
+@@ -238,9 +238,6 @@ def config_user_account(self, ovfenv):
+         self.osutil.conf_sudoer(ovfenv.username,
+                                 nopasswd=ovfenv.user_password is None)
+ 
+-        logger.info("Configure sshd")
+-        self.osutil.conf_sshd(ovfenv.disable_ssh_password_auth)
+-
+         self._download_ssh_keys_if_needed(ovfenv)
+         self.deploy_ssh_pubkeys(ovfenv)
+         self.deploy_ssh_keypairs(ovfenv)
diff --git a/pkgs/by-name/wa/walinuxagent/package.nix b/pkgs/by-name/wa/walinuxagent/package.nix
new file mode 100644
index 000000000000..6902f2c49e91
--- /dev/null
+++ b/pkgs/by-name/wa/walinuxagent/package.nix
@@ -0,0 +1,96 @@
+{
+  coreutils,
+  fetchFromGitHub,
+  lib,
+  python312,
+  bash,
+  openssl,
+  nixosTests,
+  udevCheckHook,
+}:
+
+let
+  python = python312;
+
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "walinuxagent";
+  version = "2.16.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "WALinuxAgent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fzApVEDuxpQOxOe2MvNvzzlJefpc+HZeXSZstWEC7i0=";
+  };
+  patches = [
+    # Suppress the following error when waagent tries to configure sshd:
+    # Read-only file system: '/etc/ssh/sshd_config'
+    ./dont-configure-sshd.patch
+  ];
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  # Replace tools used in udev rules with their full path and ensure they are present.
+  postPatch = ''
+    substituteInPlace config/66-azure-storage.rules \
+      --replace-fail readlink '${coreutils}/bin/readlink' \
+      --replace-fail cut '${coreutils}/bin/cut' \
+      --replace-fail '/bin/sh' '${bash}/bin/sh'
+    substituteInPlace config/99-azure-product-uuid.rules \
+      --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'
+    substituteInPlace azurelinuxagent/common/conf.py \
+      --replace-fail '/usr/bin/openssl' '${openssl}/bin/openssl'
+  '';
+
+  build-system = with python.pkgs; [ setuptools ];
+
+  dependencies = with python.pkgs; [ distro ];
+
+  # The udev rules are placed to the wrong place.
+  # Move them to their default location.
+  # Keep $out/${python.sitePackages}/usr/sbin/waagent where it is.
+  # waagent re-executes itself in UpdateHandler.run_latest, even if autoupdate
+  # is disabled, manually spawning a python interprever with argv0.
+  # We can't use the default python program wrapping mechanism, as it uses
+  # wrapProgram which doesn't support --argv0.
+  # So instead we make our own wrapper in $out/bin/waagent, setting PATH and
+  # PYTHONPATH.
+  # PATH contains our PYTHON, and PYTHONPATH stays set, so this should somewhat
+  # still work.
+  preFixup = ''
+    mv $out/${python.sitePackages}/etc $out/
+
+    buildPythonPath
+
+    mkdir -p $out/bin
+    makeWrapper $out/${python.sitePackages}/usr/sbin/waagent $out/bin/waagent \
+      --set PYTHONPATH $PYTHONPATH \
+      --prefix PATH : $program_PATH \
+      --argv0 $out/${python.sitePackages}/usr/sbin/waagent
+  '';
+
+  dontWrapPythonPrograms = false;
+
+  passthru.tests = {
+    inherit (nixosTests) waagent;
+  };
+
+  meta = {
+    description = "Microsoft Azure Linux Agent (waagent)";
+    mainProgram = "waagent";
+    longDescription = ''
+      The Microsoft Azure Linux Agent (waagent)
+      manages Linux provisioning and VM interaction with the Azure
+      Fabric Controller'';
+    homepage = "https://github.com/Azure/WALinuxAgent";
+    maintainers = with lib.maintainers; [ codgician ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index da24dd88466c..7de36b82842d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3040,6 +3040,7 @@ mapAliases {
   vtkWithQt5 = throw "'vtkWithQt5' has been removed. Consider using 'vtkWithQt6' instead."; # Added 2025-09-06
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
+  waagent = walinuxagent; # Added 2026-12-28
   waifu2x-converter-cpp = throw "'waifu2x-converter-cpp' has been removed as it is unmaintained upstream"; # Added 2026-09-20
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
