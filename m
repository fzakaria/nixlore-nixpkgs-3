From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages.nixpart0 doesn't build
Date: Thu, 30 Apr 2020 12:16:07 +0000
Message-ID: <86403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86403
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`python2Packages.nixpart0` fails to build.

Tested on both

* current nixpkgs (commit 01790228caaeb9ac8e16bb9ef32a925592159248)
* nixpkgs 20.03

Impact: It is apparently used as part of nixops deploy on hetzner, so my deployment is blocked on this.

**To Reproduce**
Steps to reproduce the behavior:

`nix build -L -f '<nixpkgs>' python2Packages.nixpart0`
or
`nix build -L -f . python2Packages.nixpart0`

in the checked out nixpkgs sources.

**Expected behavior**

The package builds without errors.

**Screenshots**

The end of the build output:
```
  /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=link gcc  -Wall -g -O2   -o cryptsetup cryptsetup-utils_crypt.o cryptsetup-utils_loop.o cryptsetup-utils_fips.o cryptsetup-utils_tools.o cryptsetup-utils_password.o cryptsetup-cryptsetup.o ../lib/libcryptsetup.la -lpopt  
  libtool: link: gcc -Wall -g -O2 -o .libs/cryptsetup cryptsetup-utils_crypt.o cryptsetup-utils_loop.o cryptsetup-utils_fips.o cryptsetup-utils_tools.o cryptsetup-utils_password.o cryptsetup-cryptsetup.o  ../lib/.libs/libcryptsetup.so -lpopt -Wl,-rpath -Wl,/nix/store/gdyd8rvq0982axbhfabjikqlgvih7nqp-cryptsetup-1.6.3/lib
  /nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: cryptsetup-utils_loop.o: in function `_sysfs_backing_file':
  /build/cryptsetup-1.6.3/src/../lib/utils_loop.c:192: undefined reference to `minor'
  /nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: /build/cryptsetup-1.6.3/src/../lib/utils_loop.c:192: undefined reference to `major'
  /nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: cryptsetup-utils_loop.o: in function `crypt_loop_device':
  /build/cryptsetup-1.6.3/src/../lib/utils_loop.c:222: undefined reference to `major'
  /nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: ../lib/.libs/libcryptsetup.so: undefined reference to `makedev'
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:613: cryptsetup] Error 1
  make[2]: Leaving directory '/build/cryptsetup-1.6.3/src'
  make[1]: *** [Makefile:451: all-recursive] Error 1
  make[1]: Leaving directory '/build/cryptsetup-1.6.3'
  make: *** [Makefile:382: all] Error 2
cannot build derivation '/nix/store/45lhiz89i33x1w1sy8i1q7qk5xrrahn8-blivet-0.17-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c36z6ivydb5wpp6zzban6vd401mwk1yg-nixpart-0.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c36z6ivydb5wpp6zzban6vd401mwk1yg-nixpart-0.4.1.drv' failed
```
[Here is the full build output](https://gist.github.com/kolloch/6143f75e5b27b190a848728a2385ff72).

**Additional context**

I found [ancient cryptsetup mailing list references](https://www.saout.de/pipermail/dm-crypt/2016-April/005172.html) to this build problem. I tried to patch in sysmacro includes to fix the problem without avail.

The URL used in the cryptsetup source, doesn't work anymore. I used the gitlab sources but they don't include the configure script yet, so I needed additional buildInputs to run "autogen.sh".

These are my attempts:
https://github.com/kolloch/nixpkgs/commit/60486dbcae0aedf4f56f5e11735e85e40610f187

**Notify maintainers**
@aszlig

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-26-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - channels(peter): `"home-manager, nixpkgs-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/home/peter/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ "python2Packages.nixpart0" ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86403
