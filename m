From: "kkettinger" <kkettinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security.wrappers: `security-wrapper` on `armv7l-linux` links dynamically against nonexistent `/usr/lib/ld.so.1`, breaking `login`, `sshd`, `sudo`, `su`, `passwd`
Date: Wed, 23 Dec 2026 20:34:44 +0000
Message-ID: <606625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606625
X-GitHub-Login: kkettinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Regression introduced by #597236 (`security-wrappers: build with -static-pie`, commit `2f2331cb2b0553298694b6e65e8478709b6b663a`; cc #605470).

On `armv7l-linux` (tested cross-compiled from `x86_64-linux` on a Toradex Apalis iMX6Q), all NixOS setuid/capability wrappers under `/run/wrappers/bin/*` (`unix_chkpwd`, `passwd`, `su`, `sudo`, `mount`, `umount`, etc.) are built as **dynamically linked** executables requesting `/usr/lib/ld.so.1` and `NEEDED: [libc.so]` instead of static binaries.

Because `/usr/lib/ld.so.1` does not exist on NixOS, executing any wrapper fails immediately with `ENOENT`. In particular, `pam_unix.so` invokes `/run/wrappers/bin/unix_chkpwd` for password verification, causing **all password authentication** (serial console `login` and `sshd`, including valid yescrypt/`$6$` hashes and `nullok` empty passwords) to fail with `Authentication failure` on a freshly booted system.

## Root cause

In `nixos/modules/security/wrappers/wrapper.nix` (called via `pkgs.pkgsStatic.callPackage ./wrapper.nix` in `nixos/modules/security/wrappers/default.nix`):
```nix
  installPhase =
    lib.optionalString (stdenv.hostPlatform.isStatic) ''
      # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is done,
      # hack in static-pie for ASLR. -static is typically appended to in makeStaticBinaries
      # adapter, so override it entirely.
      export NIX_CFLAGS_LINK="-static-pie"
    ''
    + ''
      mkdir -p $out/bin
      $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
    '';
```
Overriding `NIX_CFLAGS_LINK="-static-pie"` replaces `-static` from `makeStaticBinaries`. However, on 32-bit ARM (`armv7l-unknown-linux-musleabihf`), **GCC's ARM32 `*link:` and `*link_command:` specs do not handle `static-pie`**:

From `armv7l-unknown-linux-musleabihf-gcc -dumpspecs` (GCC 16.2.0):
```text
*startfile:
... static:crt1.o%s; static-pie:rcrt1.o%s; pie:Scrt1.o%s; :crt1.o%s ...

*link:
...
    %{static:-Bstatic}
    %{shared:-shared}
    %{symbolic:-Bsymbolic}
    %{!static:
      %{rdynamic:-export-dynamic}
      %{!shared:-dynamic-linker ...}}

*link_command:
... %{static|shared|r:;pie:-pie} ...
```
Notice what happens when `-static-pie` is passed to ARM32 GCC:
1. `*startfile:` selects `rcrt1.o` (which musl 1.2.6 does ship for `armv7l`).
2. `*link:` only checks `%{static:-Bstatic}` and `%{!static: ... -dynamic-linker ...}`. Because `-static-pie` does not match `static`, GCC omits `-Bstatic` and falls into the dynamic-linking branch.
3. `*link_command:` only passes `-pie` for `pie:`, not `static-pie:`.
4. The linker silently succeeds and produces a non-PIE, dynamically-linked `EXEC` with `PT_INTERP = /usr/lib/ld.so.1` and `DT_NEEDED = libc.so`.

### Steps to reproduce

1. Build a minimal `armv7l-linux` NixOS system (e.g. cross-compiled from `x86_64-linux` with `nixpkgs.hostPlatform = "armv7l-linux"` and `nixpkgs.buildPlatform = "x86_64-linux"`).
2. Inspect any generated `security-wrapper-*` binary from `suid-sgid-wrappers-start`, e.g. `security-wrapper-unix_chkpwd`:
```bash
armv7l-unknown-linux-gnueabihf-readelf -h -l -d \
  /nix/store/<hash>-security-wrapper-unix_chkpwd-armv7l-unknown-linux-musleabihf/bin/security-wrapper \
  | grep -E "Class:|Machine:|Type:|Flags:|INTERP|interpreter|NEEDED"
```
### Expected behaviour

### Actual output (broken)
```text
  Class:                             ELF32
  Type:                              EXEC (Executable file)
  Machine:                           ARM
  Flags:                             0x5000400, Version5 EABI, hard-float ABI
  INTERP         0x000114 0x00010114 0x00010114 0x00011 0x00011 R   0x1
      [Requesting program interpreter: /usr/lib/ld.so.1]
 0x00000001 (NEEDED)                     Shared library: [libc.so]
 0x6ffffffb (FLAGS_1)                    Flags: NOW
```
On target hardware, booting the resulting image and attempting to log in as `root` via serial `agetty`/`login` or `sshd` fails every time:
```text
login[742]: pam_unix(login:auth): authentication failure; logname=LOGIN uid=0 euid=0 tty=/dev/ttymxc0 ruser= rhost=  user=root
login[742]: FAILED LOGIN (1) on '/dev/ttymxc0' FOR 'root', Authentication failure
```
### Expected output (with `-static` instead of `-static-pie`)
```text
  Class:                             ELF32
  Type:                              EXEC (Executable file)
  Machine:                           ARM
  Flags:                             0x5000400, Version5 EABI, hard-float ABI
There is no dynamic section in this file.
```
With the binary linked using `-static`, `unix_chkpwd`, serial `login`, and `sshd` password authentication all work as expected.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

## Suggested upstream fixes

1. **In `nixos/modules/security/wrappers/wrapper.nix` (Nixpkgs):**
   - Only set `NIX_CFLAGS_LINK="-static-pie"` on architectures whose GCC actually supports `-static-pie` (e.g. `isx86_64`, `isAarch64`, `isRiscV64`, or via a `hostPlatform` capability flag such as in `NixOS/nixpkgs#515233`), keeping `-static` on `armv7l` / 32-bit ARM.
   - Add a build-time check (e.g. `doInstallCheck` / `postFixup` using `readelf`) asserting that `security-wrapper` has no `PT_INTERP` / `DT_NEEDED` when `stdenv.hostPlatform.isStatic`, so a silent fallback to dynamic linking fails the build instead of producing an un-loggable system image.
2. **In upstream GCC (`gcc/config/arm/linux-elf.h`):**
   - Wire `static-pie` into ARM32's `LINUX_TARGET_LINK_SPEC` (`%{static-pie:-Bstatic -pie --no-dynamic-linker -z text}` and excluding `static-pie` from the `-dynamic-linker` clause), matching `x86_64` and `aarch64`.

### System metadata

- **nixpkgs rev:** `1e69be93f90631933f1b6cb823bc985c152d2575` (`nixpkgs-unstable`)
- **Build platform:** `x86_64-linux`
- **Host platform:** `armv7l-linux` (Toradex Apalis iMX6Q on Ixora v1.1)
- **Cross compiler (wrapper):** `armv7l-unknown-linux-musleabihf-gcc (GCC) 16.2.0`
- **musl:** `1.2.6`
- **linux-pam:** `1.7.3`
- **shadow:** `4.20.4`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606625
