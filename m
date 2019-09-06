From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -qa --json fails on Darwin
Date: Fri, 06 Sep 2019 13:12:24 +0000
Message-ID: <68206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68206
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On Darwin, `nix-env -qa --json` fails, hitting [this assertion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix#L56) in [pkgs/os-specific/linux/kernel/generic.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix):
```nix
assert stdenv.isLinux;
```

**To Reproduce**
Run `nix-env -qa --json --show-trace > /dev/null` on Darwin.

**Expected behavior**
Successful completion.

**Screenshots**
Here's the full stacktrace:
```
$ nix-env -qa --json --show-trace > /dev/null
error: while evaluating 'assertValidity' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:247:20, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:278:18:
while evaluating 'checkValidity' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:228:19, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:248:18:
while evaluating 'hasDeniedUnfreeLicense' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:64:28, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:229:8:
while evaluating 'isUnfree' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:50:14, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:67:5:
while evaluating 'toList' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/lists.nix:283:12, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/stdenv/generic/check-meta.nix:67:15:
while evaluating the attribute 'meta.license' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/os-specific/linux/bcc/default.nix:91:5:
while evaluating the attribute 'linux_latest.override' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:15947:3:
while evaluating the attribute 'kernel' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:15785:12:
while evaluating the attribute 'linux_5_2' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:15746:3:
while evaluating 'callPackageWith' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:108:35, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:15746:15:
while evaluating 'makeOverridable' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.2.nix:1:1, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:69:12:
while evaluating 'buildLinux' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:16042:16, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.2.nix:5:1:
while evaluating 'callPackageWith' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:108:35, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/top-level/all-packages.nix:16042:23:
while evaluating 'makeOverridable' at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:1:1, called from /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/lib/customisation.nix:69:12:
assertion failed at /nix/store/jidng5zyl4jmxfyk8zh3gzqn9gxl36dc-nixpkgs-19.09pre191265.c4adeddb5f8/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:56:1
```

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sichatte): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
 - nixpkgs: `/Users/sichatte/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68206
