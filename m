From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundle an expression that produces the smallest viable NixOS image
Date: Fri, 30 Oct 2020 23:09:22 +0000
Message-ID: <21315.c719838479@nixpkgs.nixlore.dev>
In-Reply-To: <21315@nixpkgs.nixlore.dev>
References: <21315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21315#issuecomment-719838479
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds very interesting, even though the issue is very old. Let me try to analyze the problem with some examples along the way. Let's take the minimal profile and construct a system closure:

```
nix-repl> nixpkgs = (builtins.getFlake "nixpkgs")
nix-repl> minimal = nixpkgs.lib.nixosSystem ({ modules = [(nixpkgs + "/nixos/modules/profiles/minimal.nix") ({...}: { nixpkgs.localSystem.system = "x86_64-linux"; })]; })
```

Its `environment.systemPackages` currently includes 117 entries:

```
nix-repl> builtins.length minimal.config.environment.systemPackages
117

nix-repl> map (pkg: pkg.name) minimal.config.environment.systemPackages
[ "nixos-container" "mdadm-4.1" "bind-9.16.7" "iproute2-5.8.0" "iputils-20200821" "net-tools-1.60_p20180626073013" "lvm2-2.03.10" "fuse-3.9.4" "fuse-2.9.9" "e2fsprogs-1.45.5" "dosfstools-4.1" "bcache-tools-1.0.7" "systemd-246" "kmod-27" "grub-2.04" "kexec-tools-2.0.20" "dbus-1.12.20" "dbus-1.12.20" "iptables-1.8.5" "dhcpcd-8.1.4" "nix-2.3.7" "nix-info" "nix-bash-completions-0.6.8" "udisks-2.8.4" "sudo-1.8.31p1" "polkit-0.116" "polkit-0.116" "linux-pam-1.3.1" "shadow-4.8" "bash-interactive-4.4-p23" "command-not-found" "nixos-build-vms" "nixos-install" "nixos-rebuild" "nixos-generate-config" "nixos-version" "nixos-enter" 
"nixos-option" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8"
 "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" 
"shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "bash-interactive-4.4-p23" "shadow-4.8" "shadow-4.8" "shadow-4.8" "shadow-4.8" "acl-2.2.53" "attr-2.4.48" "bash-interactive-4.4-p23" "bzip2-1.0.6.0.1" "coreutils-8.31" "cpio-2.13" "curl-7.72.0" "diffutils-3.7" "findutils-4.7.0" "gawk-5.1.0" "glibc-2.31" "getent-1003.1-2008" "getconf-1003.1-2008" "gnugrep-3.4" "patch-2.7.6" "gnused-4.8" "gnutar-1.32" "gzip-1.10" "xz-5.2.5" "less-551" "libcap-2.27" "nano-5.2" "ncurses-6.2" "libressl-3.1.3" "openssh-8.3p1" "procps-3.3.16" "shadow-4.8" "time-1.9" "util-linux-2.36" "which-2.21" "zstd-1.4.5" "perl-5.32.0" "rsync-3.1.3" "strace-5.8" "openresolv-3.11.0" "glibc-locales-2.31" "sound-theme-freedesktop-0.8" "kbd-2.0.4" "shared-mime-info-1.13.1" ]
```

What seems suspicious to me in this configuration:

1. `shadow-4.8` is mentioned 40 times. All of these seem to be one and the same, proved by the following snippet:
   ```
   nix-repl> shadows = builtins.filter (pkg: pkg.name == "shadow-4.8") minimal.config.environment.systemPackages 
   
   nix-repl> builtins.filter (pkg: pkg != (builtins.elemAt shadows 0)) shadows                                   
   [ «derivation /nix/store/iw2s54k62qj7ibrx1cxj71w5b0jlsi1d-shadow-4.8.drv» ]
   ```
   It occurs to me that multiple modules can insert the same package in `environment.systemPackages` and Nix seems to de- duplicate it, collapsing multiple mentions of the same derivation when building closures. For purposes of this analysis, let's ignore the duplicates and proceed to examine the package list.
2. `sound-theme-freedesktop` seems to be included even when sound is disabled:
   ```
   nix-repl> minimal.config.sound.enable
   false
   ```
3. `bcache-tools` seems to be included even when `bcachefs` is not present in `boot.supportedFilesystems` - looks like a bug.
   ```
   nix-repl> minimal.config.boot.supportedFilesystems                                                                                                                                                               
   [ ]
   ```
4. `udisks` isn't strictly required, but I found it useful when needing to quickly mount a block device or set up a loop device from a non-root user. Nevertheless, it is **NOT** absolutely required, and thus can be disabled:
   ```nix
   {...}: { services.udisks2.enable = false; }
   ```
5. Archiving utilities and generally useful utilities like `grep`, `gawk` or `curl` seem to be present - these can be pulled with Nix easily if required. They're defined in [nixos/modules/config/system-path.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/system-path.nix) - removing them requires overriding this file.

This is by no means a complete analysis - but some starting points for slimming down a NixOS profile are present, and could be a good way to jumpstart solving this issue.
