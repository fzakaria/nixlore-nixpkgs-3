From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc7 cannot be (cross-)built
Date: Thu, 21 May 2020 21:59:51 +0000
Message-ID: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

gcc7 build fails.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build -L -f '<nixpkgs>' pkgsCross.aarch64-multiplatform.gcc7`

**Expected behavior**

Build should succeed

**Additional context**

The actual build failure is this:
```
gcc-debug> In file included from ../../../gcc-7.5.0/libgomp/icv-device.c:29:
gcc-debug> ../../../gcc-7.5.0/libgomp/libgomp.h:1092:24: error: 'gomp_ialias_omp_set_default_device' specifies less restrictive attribute than its target 'omp_set_default_device': 'nothrow' [-Werror=missing-attributes]
gcc-debug> 1092 |   extern __typeof (fn) gomp_ialias_##fn \
gcc-debug> |                        ^~~~~~~~~~~~
gcc-debug> ../../../gcc-7.5.0/libgomp/icv-device.c:72:1: note: in expansion of macro 'ialias'
gcc-debug> 72 | ialias (omp_set_default_device)
gcc-debug> | ^~~~~~
gcc-debug> ../../../gcc-7.5.0/libgomp/icv-device.c:32:1: note: 'gomp_ialias_omp_set_default_device' target declared here
gcc-debug> 32 | omp_set_default_device (int device_num)
gcc-debug> | ^~~~~~~~~~~~~~~~~~~~~~
gcc-debug> In file included from ../../../gcc-7.5.0/libgomp/icv-device.c:29:
gcc-debug> ../../../gcc-7.5.0/libgomp/libgomp.h:1092:24: error: 'gomp_ialias_omp_is_initial_device' specifies less restrictive attribute than its target 'omp_is_initial_device': 'nothrow' [-Werror=missing-attributes]
gcc-debug> 1092 |   extern __typeof (fn) gomp_ialias_##fn \
gcc-debug> |                        ^~~~~~~~~~~~
gcc-debug> ../../../gcc-7.5.0/libgomp/icv-device.c:77:1: note: in expansion of macro 'ialias'
gcc-debug> 77 | ialias (omp_is_initial_device)
gcc-debug> | ^~~~~~
```
I think it is possible that it is happening because stdenv uses a newer gcc and is barfing on this.

**Notify maintainers**
```
nix-repl> pkgsCross.aarch64-multiplatform.gcc7.meta.maintainers
[ ]
```
**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.09pre225898.7319061eef4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre225898.7319061eef4"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88554
