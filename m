From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-minipli: Init at 4.9.40
Date: Fri, 04 Aug 2017 15:34:23 +0000
Message-ID: <27935.patch.ab083487db08@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935/commits/ab083487db08c1822b4009d13c64f5d17d66ced5
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/grsecurity.nix         |   2 +-
 nixos/tests/grsecurity.nix                    |  46 ++++++++
 .../linux/kernel/common-config.nix            |  48 +++++---
 .../linux/kernel/grsecurity-config.nix        | 111 ++++++++++++++++++
 .../linux/kernel/grsecurity-nixos-kmod.patch  |  21 ++++
 .../linux/kernel/linux-minipli.nix            |  30 +++++
 pkgs/os-specific/linux/kernel/patches.nix     |   7 ++
 pkgs/top-level/all-packages.nix               |  22 +++-
 8 files changed, 269 insertions(+), 18 deletions(-)
 create mode 100644 nixos/tests/grsecurity.nix
 create mode 100644 pkgs/os-specific/linux/kernel/grsecurity-config.nix
 create mode 100644 pkgs/os-specific/linux/kernel/grsecurity-nixos-kmod.patch
 create mode 100644 pkgs/os-specific/linux/kernel/linux-minipli.nix

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index d23c7f2e86de..612b174d428e 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -54,7 +54,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelPackages = mkForce pkgs.linuxPackages_grsec_nixos;
+    boot.kernelPackages = mkForce pkgs.linuxPackages_minipli;
 
     boot.kernelParams = [ "grsec_sysfs_restrict=0" ]
       ++ optional cfg.disableEfiRuntimeServices "noefi";
diff --git a/nixos/tests/grsecurity.nix b/nixos/tests/grsecurity.nix
new file mode 100644
index 000000000000..d4a419fd0e39
--- /dev/null
+++ b/nixos/tests/grsecurity.nix
@@ -0,0 +1,46 @@
+# Basic test to make sure grsecurity works
+
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "grsecurity";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ copumpkin joachifm ];
+  };
+
+  machine = { config, pkgs, ... }:
+    { security.grsecurity.enable = true;
+      boot.kernel.sysctl."kernel.grsecurity.audit_mount" = 0;
+      boot.kernel.sysctl."kernel.grsecurity.deter_bruteforce" = 0;
+      networking.useDHCP = false;
+    };
+
+  testScript = ''
+    subtest "grsec-lock", sub {
+      $machine->succeed("systemctl is-active grsec-lock");
+      $machine->succeed("grep -Fq 1 /proc/sys/kernel/grsecurity/grsec_lock");
+      $machine->fail("echo -n 0 >/proc/sys/kernel/grsecurity/grsec_lock");
+    };
+
+    subtest "paxtest", sub {
+      # TODO: running paxtest blackhat hangs the vm
+      my @pax_mustkill = (
+        "anonmap", "execbss", "execdata", "execheap", "execstack",
+        "mprotanon", "mprotbss", "mprotdata", "mprotheap", "mprotstack",
+      );
+      foreach my $name (@pax_mustkill) {
+        my $paxtest = "${pkgs.paxtest}/lib/paxtest/" . $name;
+        $machine->succeed($paxtest) =~ /Killed/ or die
+      }
+    };
+
+    # tcc -run executes run-time generated code and so allows us to test whether
+    # paxmark actually works (otherwise, the process should be terminated)
+    subtest "tcc", sub {
+      $machine->execute("echo -e '#include <stdio.h>\nint main(void) { puts(\"hello\"); return 0; }' >main.c");
+      $machine->succeed("${pkgs.tinycc}/bin/tcc -run main.c");
+    };
+
+    subtest "RBAC", sub {
+      $machine->succeed("[ -c /dev/grsec ]");
+    };
+  '';
+})
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 5e2b1d610e78..1f5a9d843dac 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -31,7 +31,6 @@ with stdenv.lib;
 
   # Debugging.
   DEBUG_KERNEL y
-  DYNAMIC_DEBUG y
   BACKTRACE_SELF_TEST n
   DEBUG_DEVRES n
   DEBUG_STACK_USAGE n
@@ -39,6 +38,10 @@ with stdenv.lib;
   SCHEDSTATS n
   DETECT_HUNG_TASK y
 
+  ${optionalString (!features.grsecurity) ''
+    DYNAMIC_DEBUG y
+  ''}
+
   ${optionalString (versionOlder version "4.4") ''
     CPU_NOTIFIER_ERROR_INJECT? n
   ''}
@@ -332,7 +335,7 @@ with stdenv.lib;
   NLS_ISO8859_1 m    # VFAT default for the iocharset= mount option
 
   # Runtime security tests
-  ${optionalString (versionOlder version "4.11") ''
+  ${optionalString ((versionOlder version "4.11") && (!features.grsecurity)) ''
     DEBUG_SET_MODULE_RONX? y # Detect writes to read-only module pages
   ''}
 
@@ -341,7 +344,11 @@ with stdenv.lib;
   STRICT_DEVMEM y # Filter access to /dev/mem
   SECURITY_SELINUX_BOOTPARAM_VALUE 0 # Disable SELinux by default
   SECURITY_YAMA? y # Prevent processes from ptracing non-children processes
-  DEVKMEM n # Disable /dev/kmem
+
+  ${optionalString (!features.grsecurity) ''
+    DEVKMEM n # Disable /dev/kmem
+  ''}
+
   ${if versionOlder version "3.14" then ''
     CC_STACKPROTECTOR? y # Detect buffer overflows on the stack
   '' else ''
@@ -445,7 +452,7 @@ with stdenv.lib;
   USB_EHCI_ROOT_HUB_TT y # Root Hub Transaction Translators
   USB_EHCI_TT_NEWSCHED y # Improved transaction translator scheduling
   ${optionalString (versionAtLeast version "4.3") ''
-    USERFAULTFD y
+    USERFAULTFD? y
   ''}
   X86_CHECK_BIOS_CORRUPTION y
   X86_MCE y
@@ -475,13 +482,16 @@ with stdenv.lib;
   CONNECTOR y
   PROC_EVENTS y
 
-  # Tracing.
-  FTRACE y
+  # Tracing
   KPROBES y
-  FUNCTION_TRACER y
-  FTRACE_SYSCALLS y
-  SCHED_TRACER y
-  STACK_TRACER y
+
+  ${optionalString (!features.grsecurity) ''
+    FTRACE y
+    FTRACE_SYSCALLS y
+    FUNCTION_TRACER y
+    SCHED_TRACER y
+    STACK_TRACER y
+  ''}
 
   ${if versionOlder version "4.11" then ''
     UPROBE_EVENT? y
@@ -491,17 +501,23 @@ with stdenv.lib;
 
   ${optionalString (versionAtLeast version "4.4") ''
     BPF_SYSCALL y
-    BPF_EVENTS y
   ''}
-  FUNCTION_PROFILER y
-  RING_BUFFER_BENCHMARK n
+
+  ${optionalString ((versionAtLeast version) "4.4" && (!features.grsecurity)) ''
+    BPF_EVENTS? y
+  ''}
+
+  ${optionalString (!features.grsecurity) ''
+    FUNCTION_PROFILER y
+    RING_BUFFER_BENCHMARK n
+
+    # Easier debugging of NFS issues.
+    SUNRPC_DEBUG y
+  ''}
 
   # Devtmpfs support.
   DEVTMPFS y
 
-  # Easier debugging of NFS issues.
-  SUNRPC_DEBUG y
-
   # Virtualisation.
   PARAVIRT? y
   HYPERVISOR_GUEST y
diff --git a/pkgs/os-specific/linux/kernel/grsecurity-config.nix b/pkgs/os-specific/linux/kernel/grsecurity-config.nix
new file mode 100644
index 000000000000..f71b7aba1b3d
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/grsecurity-config.nix
@@ -0,0 +1,111 @@
+{ stdenv, version }:
+
+with stdenv.lib;
+
+''
+GCC_PLUGINS y
+GRKERNSEC y
+GRKERNSEC_CONFIG_CUSTOM y # do custom configuration
+PAX y
+
+# PaX control
+PAX_SOFTMODE y
+PAX_PT_PAX_FLAGS y
+PAX_XATTR_PAX_FLAGS y
+PAX_EI_PAX n
+
+# PaX Nonexecutable Pages
+PAX_NOEXEC y
+PAX_PAGEEXEC y
+PAX_EMUTRAMP y
+PAX_MPROTECT y
+PAX_MPROTECT_COMPAT n
+PAX_ELFRELOCS n
+PAX_KERNEXEC_PLUGIN_METHOD_BTS y # See PAX_RAP
+
+# PaX ASLR
+PAX_ASLR y
+PAX_RANDKSTACK y # Kernel Task Stack
+PAX_RANDUSTACK y # User Stack
+PAX_RANDMMAP y # Mmap without a base
+
+# PaX Miscellaneous
+PAX_MEMORY_SANITIZE y
+PAX_MEMORY_STACKLEAK y # bzero stack
+PAX_MEMORY_STRUCTLEAK y # bzero structs
+PAX_REFCOUNT y # (re)count references
+PAX_USERCOPY y # apply bounds copy_{from, to}_user
+PAX_SIZE_OVERFLOW y # assert size signature on function arguments
+PAX_SIZE_OVERFLOW_EXTRA n # do extra dynamic analysis
+PAX_INITIFY y # free unused kernel functions
+PAX_INITIFY_VERBOSE y # enable verbose mode to aid in debugging
+PAX_RAP y # rop protection
+
+# Memory Protections
+GRKERNSEC_KMEM n # disable /dev/kmem, /dev/mem, /dev/port, /dev/cpu/*/msr
+GRKERNSEC_IO y # ioperm restriction
+GRKERNSEC_BPF_HARDEN y # harden bpf jit
+GRKERNSEC_PERF_HARDEN y # /proc/sys/kernel/perf_event_paranoid => 3
+GRKERNSEC_RAND_THREADSTACK y # put gap btw thread stacks
+GRKERNSEC_PROC_MEMMAP y # disable /proc/self/{maps,stat}
+GRKERNSEC_KSTACKOVERFLOW y # put barrier between kernel task (struct & stack)
+GRKERNSEC_BRUTE y # disable brute forcing (meh?)
+GRKERNSEC_MODHARDEN y # autoload modules from group=users
+GRKERNSEC_HIDESYM n # hide symbols in /proc (ie kallsyms)
+GRKERNSEC_RANDSTRUCT n # randomize task struct
+GRKERNSEC_KERN_LOCKOUT y # Lockout violating user
+
+# Role Based Access Control Options (RBAC)
+GRKERNSEC_ACL_MAXTRIES 3 # max tries to access RBAC
+GRKERNSEC_ACL_TIMEOUT 30 # timeout to retry to access RBAC
+
+# Filesystem Protections
+GRKERNSEC_PROC n # enable /proc restrictions
+GRKERNSEC_LINK y # follow symlinx restrictions
+GRKERNSEC_FIFO n # restrict FIFO's
+GRKERNSEC_SYSFS_RESTRICT y
+GRKERNSEC_ROFS y
+GRKERNSEC_DEVICE_SIDECHANNEL y # prevent side-channel, timing to devices
+
+# Kernel Audititing
+GRKERNSEC_AUDIT_GROUP n # audit everybody, not just a group
+GRKERNSEC_EXECLOG n # log execve(), disables, too much noise
+GRKERNSEC_RESLOG y # resource limit overstep logging
+GRKERNSEC_CHROOT_EXECLOG n # chroot() execve() logging
+GRKERNSEC_AUDIT_PTRACE y # log ptrace()
+GRKERNSEC_AUDIT_CHDIR n # log chdir()
+GRKERNSEC_AUDIT_MOUNT y # log mount()
+GRKERNSEC_SIGNAL y # signal SIGSEGV
+GRKERNSEC_FORKFAIL y # log failed fork()
+GRKERNSEC_TIME y # log time changes
+GRKERNSEC_PROC_IPADDR y # put /proc/pid/ipaddr of the user
+GRKERNSEC_RWXMAP_LOG y # log denied RWX mmap() calls
+
+# Executable Protections
+GRKERNSEC_DMESG n # deny dmesg(8)
+GRKERNSEC_HARDEN_PTRACE y # don't attach to random process
+GRKERNSEC_PTRACE_READEXEC y # ptrace() only elfs that are readable to the user
+GRKERNSEC_SETXID y # enforce all threads to drop priviledges at once
+GRKERNSEC_HARDEN_IPC y # harden IPC objects
+GRKERNSEC_HARDEN_TTY y # harden tty
+GRKERNSEC_TPE n # trusted path executions
+
+# Network Protections
+GRKERNSEC_BLACKHOLE y # network blackhole, (no RST etc)
+GRKERNSEC_NO_SIMULT_CONNECT n
+GRKERNSEC_SOCKET n # restict sockets to a GID
+
+# Physical Protections
+GRKERNSEC_DENYUSB n # deny new usb devices
+
+# Sysctl Support
+GRKERNSEC_SYSCTL y
+GRKERNSEC_SYSCTL_DISTRO y
+
+# Assume that appropriate sysctls are toggled once the system is up
+GRKERNSEC_SYSCTL_ON n
+
+# Logging Options
+GRKERNSEC_FLOODTIME 3
+GRKERNSEC_FLOODBURST 4
+''
diff --git a/pkgs/os-specific/linux/kernel/grsecurity-nixos-kmod.patch b/pkgs/os-specific/linux/kernel/grsecurity-nixos-kmod.patch
new file mode 100644
index 000000000000..a47045ce6fd4
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/grsecurity-nixos-kmod.patch
@@ -0,0 +1,21 @@
+diff -ru a/kernel/kmod.c b/kernel/kmod.c
+--- a/kernel/kmod.c	2016-04-21 17:06:09.882281660 +0200
++++ b/kernel/kmod.c	2016-04-21 17:08:17.458949309 +0200
+@@ -290,11 +290,12 @@
+ 	   out the path to be used prior to this point and are now operating
+ 	   on that copy
+ 	*/
+-	if ((strncmp(sub_info->path, "/sbin/", 6) && strncmp(sub_info->path, "/usr/lib/", 9) &&
+-	     strncmp(sub_info->path, "/lib/", 5) && strncmp(sub_info->path, "/lib64/", 7) &&
+-	     strncmp(sub_info->path, "/usr/libexec/", 13) && strncmp(sub_info->path, "/usr/bin/", 9) &&
+-	     strncmp(sub_info->path, "/usr/sbin/", 10) && strcmp(sub_info->path, "/bin/false") && 
+-	     strcmp(sub_info->path, "/usr/share/apport/apport")) || strstr(sub_info->path, "..")) {
++	if ((strncmp(sub_info->path, "/run/current-system/sw/bin/", 27) &&
++	     strncmp(sub_info->path, "/run/current-system/sw/sbin/", 28) &&
++	     strncmp(sub_info->path, "/bin/false", 10) &&
++	     strncmp(sub_info->path, "/nix/store/", 11) &&
++	     strncmp(sub_info->path, "/run/current-system/systemd/", 28)) ||
++	    strstr(sub_info->path, "..")) {
+ 		printk(KERN_ALERT "grsec: denied exec of usermode helper binary %.950s located outside of permitted system paths\n", sub_info->path);
+ 		retval = -EPERM;
+ 		goto out;
diff --git a/pkgs/os-specific/linux/kernel/linux-minipli.nix b/pkgs/os-specific/linux/kernel/linux-minipli.nix
new file mode 100644
index 000000000000..6788ed0e55ad
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-minipli.nix
@@ -0,0 +1,30 @@
+{ stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
+
+with stdenv.lib;
+
+let
+  version = "4.9.40";
+  sha256 = "1rv345hciwc1mjz6r8wx8f0fqd4mkc84q36nna7xq1rlgml8m933";
+in
+
+import ./generic.nix (args // {
+  inherit version;
+
+  extraMeta.branch = intersperse "." (take 2 (splitString "." version));
+  modDirVersion = "${version}-unofficial+grsec";
+
+  src = fetchFromGitHub {
+    inherit sha256;
+    owner = "minipli";
+    repo = "linux-unofficial_grsec";
+    rev = "v${version}-unofficial_grsec";
+  };
+
+  kernelPatches = args.kernelPatches;
+
+  features.iwlwifi = true;
+  features.efiBootStub = true;
+  features.needsCifsUtils = true;
+  features.netfilterRPFilter = true;
+  features.grsecurity = true;
+} // (args.argsOverride or {}))
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 1747d34fe112..7d683c6a0d7c 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -156,4 +156,11 @@ rec {
         sha256 = "10dmv3d3gj8rvj9h40js4jh8xbr5wyaqiy0kd819mya441mj8ll2";
       };
     };
+
+  # This patch relaxes grsec constraints on the location of usermode helpers,
+  # e.g., modprobe, to allow calling into the Nix store.
+  grsecurity_nixos_kmod = {
+    name  = "grsecurity-nixos-kmod";
+    patch = ./grsecurity-nixos-kmod.patch;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f655579d6c4..f534f383912d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1052,7 +1052,7 @@ with pkgs;
   glock = callPackage ../development/tools/glock { };
 
   glslviewer = callPackage ../development/tools/glslviewer { };
-  
+
   gmic = callPackage ../tools/graphics/gmic { };
 
   goa = callPackage ../development/tools/goa { };
@@ -12043,6 +12043,25 @@ with pkgs;
 
   klibcShrunk = lowPrio (callPackage ../os-specific/linux/klibc/shrunk.nix { });
 
+  linux_minipli = callPackage ../os-specific/linux/kernel/linux-minipli.nix {
+    kernelPatches = with kernelPatches; [
+      kernelPatches.bridge_stp_helper
+      kernelPatches.p9_fixes
+      kernelPatches.modinst_arg_list_too_long
+      kernelPatches.cpu-cgroup-v2."4.9"
+      kernelPatches.grsecurity_nixos_kmod
+    ]
+    ++ lib.optionals ((platform.kernelArch or null) == "mips")
+    [ kernelPatches.mips_fpureg_emu
+      kernelPatches.mips_fpu_sigill
+      kernelPatches.mips_ext3_n32
+    ];
+    extraConfig = import ../os-specific/linux/kernel/grsecurity-config.nix {
+      inherit stdenv;
+      inherit (linux) version;
+    };
+  };
+
   linux_hardened_copperhead = callPackage ../os-specific/linux/kernel/linux-hardened-copperhead.nix {
     kernelPatches = with kernelPatches; [
       kernelPatches.bridge_stp_helper
@@ -12316,6 +12335,7 @@ with pkgs;
 
   # Build the kernel modules for the some of the kernels.
   linuxPackages_hardened_copperhead = linuxPackagesFor pkgs.linux_hardened_copperhead;
+  linuxPackages_minipli = linuxPackagesFor pkgs.linux_minipli;
   linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
   linuxPackages_3_10 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_3_10);
