From: "truls" <truls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: findutils tests fails
Date: Mon, 17 Feb 2020 13:30:48 +0000
Message-ID: <80352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80352
X-GitHub-Login: truls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building the findutils package on old linuxes (I tried CentOS 6, kernel 2.6.32) fails due to two failing tests involving the `getdtablesize` function. I can only reproduce this problem when building the package using the nix toolchain on CentOS 6. Building directly on CentOS 6 and building with nix on Fedora 31 works.

The findutils package was previosly patched by nix to disable the failing tests (https://github.com/NixOS/nixpkgs/pull/67753/files), but these patches were removed when updating the package to its current version

**To Reproduce**
Steps to reproduce the behavior:
1. Find a CentOS 6 (2.6.32) box
2. Build the findutils nix package

Quck test to see if the problem is present:
1. Configure the findutils source
2. Go to the gnulib-tests directory
3. Build the failing test:
   gcc -o test-getdtablesize -I .. test-getdtablesize.c
4. ./test-getdtablesize

**Expected behavior**
The package should build without test failures.

**Metadata**
```
[trulsas@centos610 bin]$ nix-shell -p nix-info --run "nix-info -m"
GC Warning: pthread_getattr_np or pthread_attr_getstack failed for main thread
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2lv26r396jarxmjlfflxm28q2vdh22hb-nix-info
copying path '/nix/store/2lv26r396jarxmjlfflxm28q2vdh22hb-nix-info' from 'https://cache.nixos.org'...
GC Warning: pthread_getattr_np or pthread_attr_getstack failed for main thread
 - system: `"x86_64-linux"`
 - host os: `Linux 2.6.32-754.27.1.el6.x86_64`
 - multi-user?: `no`
 - sandbox: `no`
GC Warning: pthread_getattr_np or pthread_attr_getstack failed for main thread
 - version: `nix-env (Nix) 2.3.2`
GC Warning: pthread_getattr_np or pthread_attr_getstack failed for main thread
 - channels(trulsas): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
GC Warning: pthread_getattr_np or pthread_attr_getstack failed for main thread
 - nixpkgs: `/home/trulsas/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: findutils
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80352
