From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysdig: segfaults
Date: Thu, 02 Mar 2017 20:28:04 +0000
Message-ID: <23404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23404
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I would be happy for any pointers for possible reasons or ways to debug this further myself, I just don't know how to begin.

When starting `sysdig` it exits with a segfault:

```
> sudo sysdig
zsh: segmentation fault  sudo sysdig
```

tail from a `strace`:

```
open("/proc/27132/task/27135/cgroup", O_RDONLY) = 13
fstat(13, {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
read(13, "9:memory:/system.slice/ntpd.serv"..., 1024) = 260
read(13, "", 1024)                      = 0
close(13)                               = 0
ioctl(3, _IOC(0, 0x73, 0x0a, 0x00), 0x69ff) = 27135
ioctl(3, _IOC(0, 0x73, 0x0b, 0x00), 0x69ff) = 27132
readlink("/proc/27132/task/27135/root", "/", 1024) = 1
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x10} ---
+++ killed by SIGSEGV +++
```

### Steps to reproduce

add this to the `configuration.nix`:

```
boot = {
  extraModulePackages = with boot.kernelPackages; [ sysdig ];
};
```

then run:

```
> sudo sysdig
zsh: segmentation fault  sudo sysdig
```

## Technical details

* System:
```
> nixos-version
17.03pre101839.53a2baa (Gorilla)
* Nix version:
`nix-env (Nix) 1.11.6`
* Nixpkgs version: `"17.03pre101839.53a2baa"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23404
