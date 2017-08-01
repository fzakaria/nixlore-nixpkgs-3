From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Technical Details section should be easier to fill out, more comprehensive, and usable in IRC
Date: Tue, 01 Aug 2017 02:18:05 +0000
Message-ID: <27758.c319248706@nixpkgs.nixlore.dev>
In-Reply-To: <27758@nixpkgs.nixlore.dev>
References: <27758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27758#issuecomment-319248706
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a sample script, here is some output, formatted special for markdown. We would obviously need to tell people to sanitize their output. Thoughts?

Command: nixos-version (present)
17.03.1599.f1311880c7 (Gorilla)

Command: lsb_release -a (absent)

Command: nix-env --version (present)
nix-env (Nix) 1.11.11

Command: nix-instantiate --eval <nixpkgs> -A lib.nixpkgsVersion (present)
"17.03.1604.7cb1cf07f5"

Command: env | grep -iE "^nix"
NIX_REMOTE=daemon
    NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /home/grahamc/.nix-profile
    NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
    NIX_OTHER_STORES=/run/nix/remote-stores/*/nix
    NIX_CONF_DIR=/etc/nix
    NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/grahamc
    NIX_BUILD_HOOK=/nix/store/d8lp1q56wp4562bygzglrllifgqxwl63-nix-1.11.11/libexec/nix/build-remote.pl
    NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix

File: /etc/os-release (present)
NAME=NixOS
    ID=nixos
    VERSION="17.03.1599.f1311880c7 (Gorilla)"
    VERSION_CODENAME=gorilla
    VERSION_ID="17.03.1599.f1311880c7"
    PRETTY_NAME="NixOS 17.03.1599.f1311880c7 (Gorilla)"
    HOME_URL="https://nixos.org/"
    SUPPORT_URL="https://nixos.org/nixos/support.html"
    BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"

File: /etc/NIXOS (present)

Command: nix-build -E let pkgs = (import <nixpkgs> {});
    in pkgs.stdenv.mkDerivation {
      name="diagnostics";
      buildInputs = [ pkgs.curl ];
      phases = [ "buildPhase" ];
      buildPhase = ''
        set +e
        set -x
        echo "Current Time: ${toString builtins.currentTime}"
        date
        curl -Ivm1 https://nixos.org;
        ls /
        set +x
      '';
    } (present)
these derivations will be built:
      /nix/store/j6h0xd69lgiq07h4mmzwc0ha66hhqzf9-diagnostics.drv
    building path(s) ‘/nix/store/cbcy8wf7xqdlh73410xl0swvcd34m5ca-diagnostics’
    building
    ++ echo 'Current Time: 1501587615'
    Current Time: 1501587615
    ++ date
    Tue Aug  1 11:40:17 UTC 2017
    ++ curl -Ivm1 https://nixos.org
    * Rebuilt URL to: https://nixos.org/
    * getaddrinfo(3) failed for nixos.org:443
    * Couldn't resolve host 'nixos.org'
    * Closing connection 0
    curl: (6) Couldn't resolve host 'nixos.org'
    ++ ls /
    bin
    dev
    etc
    nix
    proc
    tmp
    ++ set +x
    builder for ‘/nix/store/j6h0xd69lgiq07h4mmzwc0ha66hhqzf9-diagnostics.drv’ failed to produce output path ‘/nix/store/cbcy8wf7xqdlh73410xl0swvcd34m5ca-diagnostics’
    error: build of ‘/nix/store/j6h0xd69lgiq07h4mmzwc0ha66hhqzf9-diagnostics.drv’ failed

Command: grep build-use-sandbox /etc/nix/nix.conf (present)
build-use-sandbox = true

Command: mount (present)
devtmpfs on /dev type devtmpfs (rw,nosuid,size=807892k,nr_inodes=2018533,mode=755)
    devpts on /dev/pts type devpts (rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=000)
    tmpfs on /dev/shm type tmpfs (rw,nosuid,nodev)
    proc on /proc type proc (rw,nosuid,nodev,noexec,relatime)
    tmpfs on /run type tmpfs (rw,nosuid,nodev,size=4039456k,mode=755)
    ramfs on /run/keys type ramfs (rw,nosuid,nodev,relatime,mode=750,gid=96)
    tmpfs on /run/wrappers type tmpfs (rw,nodev,relatime)
    sysfs on /sys type sysfs (rw,nosuid,nodev,noexec,relatime)
    /dev/mapper/cryptroot on / type ext4 (rw,relatime,data=ordered)
    /dev/mapper/cryptroot on /nix/store type ext4 (ro,relatime,data=ordered)
    securityfs on /sys/kernel/security type securityfs (rw,nosuid,nodev,noexec,relatime)
    tmpfs on /sys/fs/cgroup type tmpfs (ro,nosuid,nodev,noexec,mode=755)
    cgroup on /sys/fs/cgroup/systemd type cgroup (rw,nosuid,nodev,noexec,relatime,xattr,release_agent=/run/current-system/systemd/lib/systemd/systemd-cgroups-agent,name=systemd)
    efivarfs on /sys/firmware/efi/efivars type efivarfs (rw,nosuid,nodev,noexec,relatime)
    cgroup on /sys/fs/cgroup/cpuset type cgroup (rw,nosuid,nodev,noexec,relatime,cpuset)
    cgroup on /sys/fs/cgroup/blkio type cgroup (rw,nosuid,nodev,noexec,relatime,blkio)
    cgroup on /sys/fs/cgroup/cpu,cpuacct type cgroup (rw,nosuid,nodev,noexec,relatime,cpu,cpuacct)
    cgroup on /sys/fs/cgroup/devices type cgroup (rw,nosuid,nodev,noexec,relatime,devices)
    cgroup on /sys/fs/cgroup/net_cls type cgroup (rw,nosuid,nodev,noexec,relatime,net_cls)
    cgroup on /sys/fs/cgroup/freezer type cgroup (rw,nosuid,nodev,noexec,relatime,freezer)
    cgroup on /sys/fs/cgroup/memory type cgroup (rw,nosuid,nodev,noexec,relatime,memory)
    cgroup on /sys/fs/cgroup/pids type cgroup (rw,nosuid,nodev,noexec,relatime,pids)
    systemd-1 on /proc/sys/fs/binfmt_misc type autofs (rw,relatime,fd=29,pgrp=1,timeout=0,minproto=5,maxproto=5,direct)
    debugfs on /sys/kernel/debug type debugfs (rw,relatime)
    mqueue on /dev/mqueue type mqueue (rw,relatime)
    hugetlbfs on /dev/hugepages type hugetlbfs (rw,relatime)
    /dev/nvme0n1p1 on /boot type vfat (rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro)
    tmpfs on /run/user/175 type tmpfs (rw,nosuid,nodev,relatime,size=1615780k,mode=700,uid=175,gid=175)
    tmpfs on /run/user/1000 type tmpfs (rw,nosuid,nodev,relatime,size=1615780k,mode=700,uid=1000,gid=100)
    pstore on /sys/fs/pstore type pstore (rw,nosuid,nodev,noexec,relatime)

Command: lsblk (present)
NAME          MAJ:MIN RM   SIZE RO TYPE  MOUNTPOINT
    nvme0n1       259:0    0   477G  0 disk
    ├─nvme0n1p1   259:1    0   500M  0 part  /boot
    ├─nvme0n1p2   259:2    0     3M  0 part
    │ └─cryptkey  254:0    0     1M  0 crypt
    ├─nvme0n1p3   259:3    0    16G  0 part
    │ └─cryptswap 254:2    0    16G  0 crypt [SWAP]
    └─nvme0n1p4   259:4    0 460.5G  0 part
      └─cryptroot 254:1    0 460.5G  0 crypt /

File: /etc/nixos/hardware-configuration.nix (present)
# Do not modify this file!  It was generated by ‘nixos-generate-config’
    # and may be overwritten by future invocations.  Please make changes
    # to /etc/nixos/configuration.nix instead.
    { config, lib, pkgs, ... }:

    {
      imports =
        [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
        ];

      boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      fileSystems."/" =
        { device = "/dev/disk/by-uuid/3aa72460-7d05-4bd4-861f-6ef8b82082dc";
          fsType = "ext4";
        };

      boot.initrd.luks.devices = {
        cryptkey = {
          device = "/dev/disk/by-uuid/aaaa545f-b1f7-4861-8591-63812f28b31b";
        };
        cryptroot = {
          device = "/dev/disk/by-uuid/70fcf3f7-a862-422c-94bd-85ac1445768e";
          keyFile = "/dev/mapper/cryptkey";
        };
        cryptswap = {
          device = "/dev/disk/by-uuid/b2775928-e8cf-41ba-9fa7-be24e64e4579";
          keyFile = "/dev/mapper/cryptkey";
        };
      };

      fileSystems."/boot" =
        { device = "/dev/disk/by-uuid/2D03-B634";
          fsType = "vfat";
        };

      swapDevices =
        [ { device = "/dev/disk/by-uuid/102799bd-d9d2-4ef6-936f-6ba9b59f168e"; }
        ];

      nix.maxJobs = lib.mkDefault 8;
    }

Command: nix-instantiate -v <nixpkgs/nixos> -A system (present)
evaluating file ‘/nix/store/d8lp1q56wp4562bygzglrllifgqxwl63-nix-1.11.11/share/nix/corepkgs/de
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/eval-con
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/default.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/trivial.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings-wi
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.n
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/sources.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/meta.nix
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/debug.nix
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/deprecated
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/systems.ni
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/customisat
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/modu
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/from-env
evaluating file ‘/etc/nixos/configuration.nix’
evaluating file ‘/etc/nixos/hardware-configuration.nix’
evaluating file ‘/etc/nixos/packages/default.nix’
evaluating file ‘/etc/nixos/packages/services.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/conf
... line repeated 25 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/hard
... line repeated 22 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/i18n
... line repeated 4 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/inst
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/misc
... line repeated 9 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/prog
... line repeated 36 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/rena
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/secu
... line repeated 19 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/serv
... line repeated 494 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/syst
... line repeated 32 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/task
... line repeated 25 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/test
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/virt
... line repeated 18 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/inst
evaluating file ‘/etc/nixos/packages/nitrokey/service.nix’
evaluating file ‘/etc/nixos/packages/symlinks/service.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/virt
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
|   evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/n
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 2 times
|   evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/n
... line repeated 13 times
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 9 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/utils.ni
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/serv
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 7 times
evaluating file ‘/nix/store/d8lp1q56wp4562bygzglrllifgqxwl63-nix-1.11.11/share/nix/corepkgs/fe
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 4 times
|   evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/n
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 424 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/inst
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 21 times
evaluating file ‘/etc/nixos/packages/motd/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 43 times
evaluating file ‘/etc/nixos/packages/i3config/default.nix’
evaluating file ‘/etc/nixos/packages/mutate/default.nix’
evaluating file ‘/etc/nixos/packages/backlight/default.nix’
evaluating file ‘/etc/nixos/packages/volume/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 176 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/doc/manual/d
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 21 times
evaluating file ‘/etc/nixos/packages/emacs/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 12 times
evaluating file ‘/etc/nixos/packages/nixpkgs-maintainer-tools/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 50 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/serv
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 83 times
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/generators.nix
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
evaluating file ‘/etc/nixos/packages/gitconfig/default.nix’
evaluating file ‘/etc/nixos/packages/gnupgconfig/default.nix’
evaluating file ‘/etc/nixos/packages/email/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
evaluating file ‘/etc/nixos/packages/timeout/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 2 times
evaluating file ‘/etc/nixos/packages/nixpkgs-pre-push/default.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collec
/nix/store/gvay1inbvdi0ym57b55ss5kw9l6s2amj-nixos-system-Morbo-17.03.1604.7cb1cf07f5.drv

Command: nix-instantiate -v <nixpkgs> -A hello (present)
evaluating file ‘/nix/store/d8lp1q56wp4562bygzglrllifgqxwl63-nix-1.11.11/share/nix/corepkgs/de
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 4 times
|   evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/n
... line repeated 13 times
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
evaluating file ‘/home/grahamc/.config/nixpkgs/config.nix’
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 25 times
|   evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/n
evaluating file ‘/nix/store/d8lp1q56wp4562bygzglrllifgqxwl63-nix-1.11.11/share/nix/corepkgs/fe
evaluating file ‘/nix/store/whxipjxm0mvlwy1ncfrxmlyl407s1vyx-nixos-17.03.1604.7cb1cf07f5/nixos
... line repeated 37 times
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collec
/nix/store/174pn05r1gl7mmna4rqldpnyd49gwjx6-hello-2.10.drv

Script:
```bash
 #!/bin/sh

if [ "${1:-}" = "--markdown" ]; then
    body() {
        echo "<details>"
        echo "<summary>$*</summary>"
        echo ""
        sed -e 's/^/    /'
        echo ""
        echo "</details>"
        echo ""
    }
else
    body() {
        echo "$*"
        echo ""
        sed -e 's/^/    /'
        echo ""
    }
fi

maybe_dump() {
    if [ -f "$1" ]; then
        body "File: $1 (present)" < "$1"
    else
        printf  "File: $1 (absent)\n\n"
    fi
}

maybe_run() {
    if hash "$1" > /dev/null 2>&1 ; then
        "$@" 2>&1 | body "Command: $* (present)"
    else
        printf  "Command: %s (absent)\n\n" "$*"

    fi
}

prune() {
    prev=""
    skipped=0;
    while read -r line; do
        if [ "$line" = "$prev" ]; then
            skipped=$((skipped + 1));
        else
            if [ "$skipped" -gt 1 ]; then
                echo "... line repeated $skipped times"
            fi
            echo "$line"
            skipped=0
            prev="$line"
        fi
    done
}

dump_envs() {
    env | grep -iE "^nix" | body "Command: env | grep -iE \"^nix\""
}

maybe_run nixos-version
maybe_run lsb_release -a
maybe_run nix-env --version
maybe_run nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion

dump_envs

maybe_dump "/etc/os-release"
maybe_dump "/etc/NIXOS"

maybe_run nix-build -E \
  'let pkgs = (import <nixpkgs> {});
    in pkgs.stdenv.mkDerivation {
      name="diagnostics";
      buildInputs = [ pkgs.curl ];
      phases = [ "buildPhase" ];
      buildPhase = '"''"'
        set +e
        set -x
        echo "Current Time: ${toString builtins.currentTime}"
        date
        curl -Ivm1 https://nixos.org;
        ls /
        set +x
      '"''"';
    }'

maybe_run grep build-use-sandbox /etc/nix/nix.conf
maybe_run mount
maybe_run lsblk
maybe_dump "/etc/nixos/hardware-configuration.nix"

maybe_run nix-instantiate -v '<nixpkgs/nixos>' -A system | cut -c1-100 | prune
maybe_run nix-instantiate -v '<nixpkgs>' -A hello | cut -c1-100 | prune

```
