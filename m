From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binaries are not stripped
Date: Thu, 05 Jan 2017 05:50:00 +0000
Message-ID: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't know if I'm missing something obvious, but the binaries are not stripped and according to the manual they should be:

```
dontStrip

    If set, libraries and executables are not stripped. By default, they are.
```

```hello``` doesn't set ```dontStrip``` but still the binary is not stripped:

```
/home/peter/.nix-profile/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

I checked on ```nixos-unstable``` and ```nixos-16.09```.

### Steps to reproduce

``` shell
nix-env -i hello
file -L $(which hello)
```

## Technical details


* NixOS: 17.03.git.6375328bc0M (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* nixpkgs: 17.03.git.6375328bc0M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21667
