From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Fri, 20 Apr 2018 21:50:44 +0000
Message-ID: <39286.patch.8f706aeea66e@nixpkgs.nixlore.dev>
In-Reply-To: <39286@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286/commits/8f706aeea66ed5543565a6f1bfc1b94a5669f331
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the following kernel options:

MODULE_SIG: when a module is loaded, a signature is checked. If it is
not present or invalid, then:
* if the kernel booted with module.sig_enforce (which is the consequence
of setting security.enforceModuleSignature=true) then the module is
rejected
* otherwise the kernel is just tainted.

MODULE_SIG_ALL: when building the kernel, a key is created and modules
are automatically signed with it. When the build is finished, we cannot
persist the key since this would put it world readable in the store so
it is just dropped. As a consequence, *only upstream kernel modules are
signed*. Third party modules like zfs cannot be signed and cannot be
loaded with security.enforceModuleSignature=true.

A nixos test is provided to test that everything works as intended.

Reference:
https://www.kernel.org/doc/html/v4.10/admin-guide/module-signing.html
---
 .../modules/security/lock-kernel-modules.nix  | 17 ++++++++++++--
 nixos/tests/kernel-signed-modules.nix         | 23 +++++++++++++++++++
 .../linux/kernel/common-config.nix            |  2 ++
 .../linux/kernel/manual-config.nix            |  3 +++
 4 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/kernel-signed-modules.nix

diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index c81521ed9b08..b8332714ad5b 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -14,9 +14,20 @@ with lib;
         question to <option>boot.kernelModules</option>.
       '';
     };
+
+    security.enforceModuleSignature = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Refuse to load any non signed kernel module.
+        Warning: currently nixpkgs signs upstream kernel modules only. This
+        means that this options will prevent you from loading any third party kernel
+        module (which is required by zfs or virtualbox for example).
+      '';
+    };
   };
 
-  config = mkIf config.security.lockKernelModules {
+  config = (mkIf config.security.lockKernelModules {
     boot.kernelModules = concatMap (x:
       if x.device != null
         then
@@ -40,5 +51,7 @@ with lib;
         ExecStart = "/bin/sh -c 'echo -n 1 >/proc/sys/kernel/modules_disabled'";
       };
     };
-  };
+  }) // (mkIf config.security.enforceModuleSignature {
+    boot.kernelParams = ["module.sig_enforce"];
+  });
 }
diff --git a/nixos/tests/kernel-signed-modules.nix b/nixos/tests/kernel-signed-modules.nix
new file mode 100644
index 000000000000..87a841650bf5
--- /dev/null
+++ b/nixos/tests/kernel-signed-modules.nix
@@ -0,0 +1,23 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "kernel-signed-modules";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ symphorien ];
+  };
+
+  machine = { config, pkgs, ... }: {
+    boot.initrd.kernelModules = ["zram"];
+    security.enforceModuleSignature = true;
+    environment.systemPackages = [ pkgs.kmod pkgs.tree pkgs.xz pkgs.binutils ];
+  };
+
+  testScript = ''
+    # check that modules copied to the initrd work
+    print $machine->succeed("lsmod");
+    print $machine->succeed("lsmod | grep zram");
+    # check we can load modules now
+    print $machine->succeed("modprobe bonding");
+    # check we cannot load an unsigned module
+    print $machine->succeed("cp /run/current-system/kernel-modules/lib/modules/*/kernel/block/bfq.ko.xz /tmp && unxz /tmp/bfq.ko.xz && strip --strip-debug /tmp/bfq.ko");
+    print $machine->fail("insmod /tmp/bfq.ko");
+  '';
+})
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4af5889fd1cd..d9aef6db6840 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -345,6 +345,8 @@ with stdenv.lib;
   NLS_ISO8859_1 m    # VFAT default for the iocharset= mount option
 
   # Runtime security tests
+  MODULE_SIG y
+  MODULE_SIG_ALL y # sign modules automatically
   ${optionalString (versionOlder version "4.11") ''
     DEBUG_SET_MODULE_RONX? y # Detect writes to read-only module pages
   ''}
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 9833bb57bafb..797cffa36afa 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -158,6 +158,9 @@ let
                           if platform.kernelTarget == "zImage" || platform.kernelTarget == "Image.gz" then "zinstall" else
                           "install") ];
 
+      # don't strip signatures off modules; anyway strip is a noop when compression is enabled.
+      dontStrip = true;
+
       postInstall = (optionalString installsFirmware ''
         mkdir -p $out/lib/firmware
       '') + (if (platform ? kernelDTB && platform.kernelDTB) then ''
