From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cln
Date: Sat, 26 Dec 2026 23:34:44 +0000
Message-ID: <607811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607811
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build .#cln` or `nix-build -A cln`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358194913

### Relevant log output

```console
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/xqc34cbrl0n9cs00cpk2yszdnh2ivkc6-bash-5.3p20/bin/bash
Making all in src
make[1]: Entering directory '/nix/var/nix/b/55biw2q6sdaj5majkaakyja3yw/cln-1.3.7/src'
/nix/store/xqc34cbrl0n9cs00cpk2yszdnh2ivkc6-bash-5.3p20/bin/bash ../libtool  --tag=CXX   --mode=compile g+>
libtool: compile:  g++ -std=gnu++11 -std=gnu++11 -DHAVE_CONFIG_H -I. -I../autoconf -I../include -I../src ->
In file included from base/cl_alloca.cc:4:
./base/cl_sysdep.h:10:10: fatal error: cln/intparam.h: No such file or directory
   10 | #include "cln/intparam.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:6441: base/cl_alloca.lo] Error 1
make[1]: Leaving directory '/nix/var/nix/b/55biw2q6sdaj5majkaakyja3yw/cln-1.3.7/src'
make: *** [Makefile:672: all-recursive] Error 1
```

### Additional context

_No response_

### System metadata

```
fetching path input 'path:/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qyxaxq3il8bqzx23rfhimwm5jvgjqrg1-lix-2.95.4/share`
 - nixpkgs: `/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source`
```

### Notify maintainers

N/A (maintainerless): https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/cln/package.nix#L20

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607811
