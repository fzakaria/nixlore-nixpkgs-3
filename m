From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Mon, 07 Feb 2022 13:33:49 +0000
Message-ID: <56040.c1031475293@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-1031475293
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I ran into this issue, but without a kernel upgrade, I just tried to install `sysdig` using `programs.sysdig.enable`.
Once installed, the module doesn't load:

```
$ modprobe sysdig
modprobe: FATAL: Module sysdig not found in directory /run/booted-system/kernel-modules/lib/modules/5.15.19
```

However, the module is available at `/run/current-system/kernel-modules/lib/modules/$(uname -r)`:

```
$ file /run/current-system/kernel-modules/lib/modules/(uname -r)/extra/sysdig-probe.ko.xz
/run/current-system/kernel-modules/lib/modules/5.15.19/extra/sysdig-probe.ko.xz: symbolic link to /nix/store/61zfsgrhkrad9fhyk3hmw5np561ghyww-sysdig-0.27.1/lib/modules/5.15.19/extra/sysdig-probe.ko.xz

$ file /run/booted-system/kernel-modules/lib/modules/(uname -r)/extra/sysdig-probe.ko.xz
/run/booted-system/kernel-modules/lib/modules/5.15.19/extra/sysdig-probe.ko.xz: cannot open `/run/booted-system/kernel-modules/lib/modules/5.15.19/extra/sysdig-probe.ko.xz' (No such file or directory)
```

It seems that `modprobe` is not searching at `/run/current-system/kernel-modules/lib/modules/$(uname -r)` despite https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/kmod/default.nix#L7

`strace` seems to confirm that:

```
$ strace -f -e trace=file modprobe sysdig 2>&1|rg '(current|booted)-system'
execve("/run/current-system/sw/bin/modprobe", ["modprobe", "sysdig"], 0x7fffef6ae6e0 /* 43 vars */) = 0
newfstatat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19", {st_mode=S_IFDIR|0555, st_size=17, ...}, 0) = 0
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.softdep", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.dep.bin", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.alias.bin", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.symbols.bin", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.builtin.alias.bin", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/booted-system/kernel-modules/lib/modules/5.15.19/modules.builtin.bin", O_RDONLY|O_CLOEXEC) = 3
modprobe: FATAL: Module sysdig not found in directory /run/booted-system/kernel-modules/lib/modules/5.15.19

```

Feels like `modprobe` is not honoring its `--with-modulesdirs` build flag.

Any ideas about why?
