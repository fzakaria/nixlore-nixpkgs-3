From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Fri, 04 Aug 2017 16:46:30 +0000
Message-ID: <27935.c320297301@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320297301
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<pre>
$ cat config.nix
{ stdenv }:
with stdenv.lib;
''
# Auto configuration with these constraints will enable most of the
# important features (RAP, UDEREF, ASLR, memory sanitization).
GRKERNSEC y
# GRKERNSEC_CONFIG_AUTO is not set
GRKERNSEC_CONFIG_CUSTOM y    # do custom configuration
# GRKERNSEC_CONFIG_DESKTOP is not set
# GRKERNSEC_CONFIG_PRIORITY_SECURITY y

# We specify virt guest rather than host here, the latter deselects e.g.,
# paravirtualization.
# GRKERNSEC_CONFIG_VIRT_GUEST y
# Note: assumes platform supports CPU-level virtualization (so no pentium 4)
# GRKERNSEC_CONFIG_VIRT_EPT y
# GRKERNSEC_CONFIG_VIRT_KVM y

# PAX PAX PAX PAX PAX PAX
PAX y

# PaX control
PAX_SOFTMODE y
PAX_PT_PAX_FLAGS y
PAX_XATTR_PAX_FLAGS y
PAX_EI_PAX n

# PaX Nonexecutable Pages
PAX_NOEXEC y
PAX_PAGEEXEC y
PAX_EMUTRAMP y
PAX_MPROTECT y
PAX_MPROTECT_COMPAT n
PAX_ELFRELOCS n
# PAX_KERNEXEC y  # Equivalent to PAGEEXEC and MPROTECT
# PAX_KERNEXEC_PLUGIN y
PAX_KERNEXEC_PLUGIN_METHOD_NONE y # cat /proc/cpuinfo|grep smep
# PAX_KERNEXEC_PLUGIN_METHOD_BTS is not set # See PAX_RAP

# PaX ASLR
PAX_ASLR y
PAX_RANDKSTACK y	     # Kernel Task Stack
PAX_RANDUSTACK y 	     # User Stack
PAX_RANDMMAP y   	     # Mmap without a base

# PaX Miscellaneous
PAX_MEMORY_SANITIZE y
PAX_MEMORY_STACKLEAK y	     # bzero stack
PAX_MEMORY_STRUCTLEAK y      # bzero structs
PAX_MEMORY_UDEREF y   	     # Userspace Deference from Kernel !! Problem?
PAX_REFCOUNT y 	  	     # (re)count references
PAX_USERCOPY y 		     # apply bounds copy_{from, to}_user
PAX_CONSTIFY_PLUGIN y  	     # make struct { void (*fun) {..} } constant.
PAX_SIZE_OVERFLOW y   	     # assert size signature on function arguments
PAX_SIZE_OVERFLOW_EXTRA n    # do extra dynamic analysis
PAX_INITIFY y 		     # free unused kernel functions
PAX_INITIFY_VERBOSE y 	     # enable verbose mode to aid in debugging
PAX_LATENT_ENTROPY y 	     # generate more entropy at boot
PAX_RAP y	   	     # rop protection

# Memory Protections
GRKERNSEC_KMEM y 	     # disable /dev/kmem, /dev/mem, /dev/port, /dev/cpu/*/msr
GRKERNSEC_IO y 	   	     # ioperm restriction
GRKERNSEC_BPF_HARDEN y	     # harden bpf jit
GRKERNSEC_PERF_HARDEN y	     # /proc/sys/kernel/perf_event_paranoid => 3
GRKERNSEC_RAND_THREADSTACK y # put gap btw thread stacks
GRKERNSEC_PROC_MEMMAP y      # disable /proc/self/{maps,stat}
GRKERNSEC_KSTACKOVERFLOW y   # put barrier between kernel task (struct & stack)
GRKERNSEC_BRUTE y 	     # disable brute forcing (meh?)
GRKERNSEC_MODHARDEN n 	     # autoload modules from group=users
GRKERNSEC_HIDESYM y 	     # hide symbols in /proc (ie kallsyms)
GRKERNSEC_RANDSTRUCT y 	     # randomize task struct
GRKERNSEC_RANDSTRUCT_PERFORMANCE y # don't randomize bit fields
GRKERNSEC_KERN_LOCKOUT y     # Lockout violating user

# Role Based Access Control Options (RBAC)
# GRKERNSEC_NO_RBAC n 	     # disable /dev/grsec and RBAC
# GRKERNSEC_ACL_HIDEKERN n   # hide kernel tasks
GRKERNSEC_ACL_MAXTRIES 3     # max tries to access RBAC
GRKERNSEC_ACL_TIMEOUT 30     # timeout to retry to access RBAC

# Filesystem Protections
GRKERNSEC_PROC y	     # enable /proc restrictions
GRKERNSEC_PROC_USER y	     # restrict non-root users
GRKERNSEC_PROC_ADD y	     # additional restrictions
GRKERNSEC_LINK y   	     # follow symlinx restrictions
GRKERNSEC_SYMLINKOWN n	     # something about symlinx?
GRKERNSEC_FIFO n     	     # restrict FIFO's
GRKERNSEC_SYSFS_RESTRICT n   # don't enable it yet
GRKERNSEC_ROFS n	     # read-only fs, don't need
GRKERNSEC_DEVICE_SIDECHANNEL y # prevent side-channel, timing to devices

# Chroot Restrictions
GRKERNSEC_CHROOT n		# disable them for now
# GRKERNSEC_CHROOT_MOUNT n
# GRKERNSEC_CHROOT_DOUBLE n
# GRKERNSEC_CHROOT_PIVOT n
# GRKERNSEC_CHROOT_CHDIR n
# GRKERNSEC_CHROOT_CHMOD n
# GRKERNSEC_CHROOT_FCHDIR n
# GRKERNSEC_CHROOT_MKNOD n
# GRKERNSEC_CHROOT_SHMAT n
# GRKERNSEC_CHROOT_UNIX n
# GRKERNSEC_CHROOT_FINDTASK n
# GRKERNSEC_CHROOT_NICE n
# GRKERNSEC_CHROOT_SYSCTL n
# GRKERNSEC_CHROOT_RENAME n
# GRKERNSEC_CHROOT_CAPS n
# GRKERNSEC_CHROOT_INITRD n

# Kernel Audititing
GRKERNSEC_AUDIT_GROUP n	     # audit everybody, not just a group
# GRKERNSEC_AUDIT_GID is not set
GRKERNSEC_EXECLOG n   	     # log execve(), disables, too much noise
GRKERNSEC_RESLOG y	     # resource limit overstep logging
GRKERNSEC_CHROOT_EXECLOG n   # chroot() execve() logging
GRKERNSEC_AUDIT_PTRACE y     # log ptrace()
GRKERNSEC_AUDIT_CHDIR n	     # log chdir()
GRKERNSEC_AUDIT_MOUNT y	     # log mount()
GRKERNSEC_SIGNAL y     # signal SIGSEGV
GRKERNSEC_FORKFAIL y   # log failed fork()
GRKERNSEC_TIME y	     # log time changes
GRKERNSEC_PROC_IPADDR y      # put /proc/pid/ipaddr of the user
GRKERNSEC_RWXMAP_LOG y	     # log denied RWX mmap() calls

# Executable Protections
GRKERNSEC_DMESG y	     # deny dmesg(8)
GRKERNSEC_HARDEN_PTRACE y    # don't attach to random process
GRKERNSEC_PTRACE_READEXEC y  # ptrace() only elfs that are readable to the user
GRKERNSEC_SETXID y	     # enforce all threads to drop priviledges at once
GRKERNSEC_HARDEN_IPC y	     # harden IPC objects
GRKERNSEC_HARDEN_TTY y	     # harden tty
GRKERNSEC_TPE n	     	     # trusted path executions

# Network Protections
GRKERNSEC_BLACKHOLE y	     # network blackhole, (no RST etc)
GRKERNSEC_NO_SIMULT_CONNECT y # very interesting option (??)
GRKERNSEC_SOCKET n	     # restict sockets to a GID

# Physical Protections
GRKERNSEC_DENYUSB n	     # deny new usb devices

# Sysctl Support
GRKERNSEC_SYSCTL y
GRKERNSEC_SYSCTL_DISTRO y
# Assume that appropriate sysctls are toggled once the system is up
GRKERNSEC_SYSCTL_ON n

# Logging Options
GRKERNSEC_FLOODTIME 3
GRKERNSEC_FLOODBURST 4
''
</pre>

Notes:

- dmesg(8) is not working, i guess its ported to vanilla already,
- disabled chroot since i want to experience, test with buildFHSEnv

I have enabled ignore unused options in manual-config and the result is as follows:
<pre>
$ cat unused_options
warning: unused option: BPF_EVENTS
warning: unused option: DEBUG_SET_MODULE_RONX
warning: unused option: DEVKMEM
warning: unused option: DYNAMIC_DEBUG
warning: unused option: FTRACE
warning: unused option: FTRACE_SYSCALLS
warning: unused option: FUNCTION_PROFILER
warning: unused option: FUNCTION_TRACER
warning: unused option: KEXEC_JUMP
warning: unused option: NOTIFIER_ERROR_INJECTION
warning: unused option: PAX_CONSTIFY_PLUGIN
warning: unused option: PAX_MEMORY_UDEREF
warning: unused option: RANDOMIZE_BASE
warning: unused option: RING_BUFFER_BENCHMARK
warning: unused option: SCHED_TRACER
warning: unused option: SECURITY_YAMA
warning: unused option: STACK_TRACER
warning: unused option: SUNRPC_DEBUG
warning: unused option: UPROBE_EVENT
warning: unused option: USERFAULTFD
</pre>

Interestingly, UDEREF is said to be unused. This is a bummer, I would like to have that feature.
Anyway, these are my experiences, I hope it helps.
