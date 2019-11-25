From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Mon, 25 Nov 2019 17:27:46 +0000
Message-ID: <9735.c558258161@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-558258161
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when I try to start a container as described in this thread:
```
lxc nixos-test 20191125172124.800 WARN     initutils - initutils.c:setproctitle:341 - Invalid argument - Failed to set cmdline
lxc nixos-test 20191125172124.954 ERROR    conf - conf.c:run_buffer:352 - Script exited with status 1
lxc nixos-test 20191125172124.954 ERROR    start - start.c:lxc_init:887 - Failed to run lxc.hook.pre-start for container "nixos-test"
lxc nixos-test 20191125172124.954 ERROR    start - start.c:__lxc_start:1988 - Failed to initialize container "nixos-test"
lxc nixos-test 20191125172124.980 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:864 - No such file or directory - Failed to receive the container state
```
`metadata.yaml`:
```
architecture: "x86_64"
creation_date: 1574699218
properties:
  architecture: "x86_64"
  description: "NixOS 19.09"
  os: "nixos"
  release: "19.09"
templates:
  /etc/hostname:
    when:
      - create
      - copy
    template: hostname.tpl
```
`templates/hostname.tpl`:
```
{{ container.name }}
```
`lxc profile show default-nixos`:
```
lxc profile show default-nixos
config:
  raw.lxc: |-
    lxc.init.cmd = /init
    lxc.apparmor.allow_incomplete = 1
description: Default profile for NixOS
devices:
  eth0:
    nictype: bridged
    parent: lxdbr0
    type: nic
  root:
    path: /
    pool: lxd
    type: disk
name: default-nixos
used_by:
- /1.0/containers/nixos-test
```
Any suggestions? At least, how can I get more debugging information out of `lxd`?

**Update:**

I just caught this in the system log:
```
lxd[983]: t=2019-11-25T11:56:32-0600 lvl=eror msg="The start hook failed" container=nixos-test err="open /var/lib/lxd/containers/nixos-test/rootfs/etc/hostname: no such file or directory"
```
This seems to support the hypothesis that there's a problem with the `metadata.yaml` or templates that I gave, but I don't know what.

**Update:**

I made some progress by removing the hostname template; now NixOS fails to boot with this output:
```

[1;32m<<< NixOS Stage 2 >>>[0m

mount: /nix/store: cannot mount /dev/disk/by-uuid/3c1ec4f3-e3c5-42dd-ac3a-b247322cb0a0 read-only.
touch: cannot touch '/etc/fstab': Too many levels of symbolic links
running activation script...
setting up /etc...
/etc/static directory contains user files. Symlinking may fail. at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 99.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 110.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 113.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 114.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 115.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 110.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 113.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 114.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 115.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 110.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 113.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 114.
Warning: something's wrong at /nix/store/vn1xs9s2akf79y1pbya2qldydbf2b22m-setup-etc.pl line 115.
mount: /dev: cannot remount devtmpfs read-write, is write-protected.
mount: /dev/pts: cannot remount devpts read-write, is write-protected.
mount: /proc: cannot remount proc read-write, is write-protected.
mount: /run/keys: WARNING: device write-protected, mounted read-only.
Activation script snippet 'specialfs' failed (32)
starting systemd...
Failed to open configuration file '/etc/systemd/system.conf': Too many levels of symbolic links
systemd 243 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
Detected virtualization lxc.
Detected architecture x86-64.
Failed to read os-release file, ignoring: Too many levels of symbolic links

Welcome to Linux!

Failed to read configured hostname: Too many levels of symbolic links
Failed to read /etc/locale.conf: Too many levels of symbolic links
Failed to read /etc/locale.conf: Too many levels of symbolic links
Failed to open generator directory /etc/systemd/system-generators: Too many levels of symbolic links
/nix/store/f1lpfdlzqa5l711zmkg32zm6nrxp95m6-systemd-243/lib/systemd/system-generators/systemd-fstab-generator failed with exit status 1.
Failed to open "/etc/systemd/system", ignoring: Too many levels of symbolic links
Unit default.target not found.
Falling back to rescue target: rescue.target
Unit rescue.target not found.
[[0;1;31m!!!!!![0m] Failed to load rescue target.
Exiting PID 1...
```
I notice lots of `Too many levels of symbolic links` but I don't know what that could be about.
