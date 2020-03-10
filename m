From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AFL QEMU build is broken
Date: Tue, 10 Mar 2020 10:25:05 +0000
Message-ID: <82232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82232
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building afl is broken because a dependency (qemu 2.8) can't be built.
This seems to be related to an update of glibc.

Probably applying the fix here https://lists.gnu.org/archive/html/qemu-devel/2019-04/msg01314.html will solve this partially, but I think further investigation is needed.

Probably the fix would be somewhere along the lines of:

- Replace the `gettid` call with `sys_gettid`
- Replace `SIOCGSTAMP` with `SIOCGSTAMP_OLD`
- Replace `SIOCGSTAMPNS` with `SIOCGSTAMPNS_OLD`

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -p afl` (see below for my current nixpkgs version)
2. See that qemu build starts
3. The build fails with the errors below.

Build error log
```
  CC      x86_64-linux-user/linux-user/syscall.o
/build/qemu-2.10.0/linux-user/syscall.c:261:16: error: static declaration of 'gettid' follows non-static declaration
  261 | _syscall0(int, gettid)
      |                ^~~~~~
/build/qemu-2.10.0/linux-user/syscall.c:191:13: note: in definition of macro '_syscall0'
  191 | static type name (void)   \
      |             ^~~~
In file included from /nix/store/7l6vcfqlq5zsxanx93yp6av1r9rny2fk-glibc-2.30-dev/include/unistd.h:1170,
                 from /build/qemu-2.10.0/include/qemu/osdep.h:75,
                 from /build/qemu-2.10.0/linux-user/syscall.c:20:
/nix/store/7l6vcfqlq5zsxanx93yp6av1r9rny2fk-glibc-2.30-dev/include/bits/unistd_ext.h:34:16: note: previous declaration of 'gettid' was here
   34 | extern __pid_t gettid (void) __THROW;
      |                ^~~~~~
/build/qemu-2.10.0/linux-user/ioctls.h:173:9: error: 'SIOCGSTAMP' undeclared here (not in a function); did you mean 'SIOCSRARP'?
  173 |   IOCTL(SIOCGSTAMP, IOC_R, MK_PTR(MK_STRUCT(STRUCT_timeval)))
      |         ^~~~~~~~~~
/build/qemu-2.10.0/linux-user/syscall.c:5597:23: note: in definition of macro 'IOCTL'
 5597 |     { TARGET_ ## cmd, cmd, #cmd, access, 0, {  __VA_ARGS__ } },
      |                       ^~~
/build/qemu-2.10.0/linux-user/ioctls.h:174:9: error: 'SIOCGSTAMPNS' undeclared here (not in a function); did you mean 'SIOCGSTAMP_OLD'?
  174 |   IOCTL(SIOCGSTAMPNS, IOC_R, MK_PTR(MK_STRUCT(STRUCT_timespec)))
      |         ^~~~~~~~~~~~
/build/qemu-2.10.0/linux-user/syscall.c:5597:23: note: in definition of macro 'IOCTL'
 5597 |     { TARGET_ ## cmd, cmd, #cmd, access, 0, {  __VA_ARGS__ } },
      |                       ^~~
make[1]: *** [/build/qemu-2.10.0/rules.mak:66: linux-user/syscall.o] Error 1
make: *** [Makefile:326: subdir-x86_64-linux-user] Error 2
builder for '/nix/store/ldl8lkvq0dn4sqjj5pdwa7c59p7zd2vp-afl-qemu-2.10.0.drv' failed with exit code 2
cannot build derivation '/nix/store/06g8llcsi12zlpq6rhcnqhkp317mfhkr-afl-2.56b.drv': 1 dependencies couldn't be built
error: build of '/nix/store/06g8llcsi12zlpq6rhcnqhkp317mfhkr-afl-2.56b.drv' failed
```
**Expected behavior**

AFL builds correctly.

**Additional context**

See also the issue in AFLplusplus: https://github.com/vanhauser-thc/AFLplusplus/issues/58.

Remove QEMU support is useful as a temporary workaround, but this prevents any users of that part of AFL (blackbox fuzzing) to be able to use the QEMU from nixpkgs.

This fix might help solve the missing SIOC\* defines: https://github.com/linux-can/can-utils/commit/e9590b1ca75d360eaf3211bebd86058214d48064

See also the HYDRA build https://hydra.nixos.org/build/113066688 and #80379

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7-hardened, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(rick): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82232
