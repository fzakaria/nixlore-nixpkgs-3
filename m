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
Message-ID: <20261223203444.o6Y4mkGaeK9weMTvVV2kdrv-S4OOHI9tTMS5CeQB9Ao@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Regression from #597236 (`2f2331cb2b0553298694b6e65e8478709b6b663a`, cc #605470).

On `armv7l-linux` (cross-compiled from `x86_64-linux`), `/run/wrappers/bin/*` are built as dynamically linked binaries (`PT_INTERP = /usr/lib/ld.so.1`, `DT_NEEDED = libc.so`). Running any wrapper fails with `ENOENT`, breaking `unix_chkpwd` (all `login`/`sshd` password auth), `sudo`, `su`, `passwd`, etc.

`nixos/modules/security/wrappers/wrapper.nix` sets `NIX_CFLAGS_LINK="-static-pie"`, overriding `-static`. ARM32 GCC's `*startfile:` handles `static-pie` (`rcrt1.o`), but its `*link:` and `*link_command:` specs only check `static` and `pie`, so `-Bstatic` and `-pie` are omitted and the linker silently emits a dynamic executable.

### Steps to reproduce

1. Build a minimal `armv7l-linux` NixOS system (e.g. `nixpkgs.hostPlatform = "armv7l-linux"`, `nixpkgs.buildPlatform = "x86_64-linux"`).
2. Inspect any `security-wrapper-*` binary:

```bash
readelf -h -l -d /nix/store/*-security-wrapper-unix_chkpwd-armv7l-unknown-linux-musleabihf/bin/security-wrapper \
  | grep -E "Type:|INTERP|interpreter|NEEDED"
```

### Expected behaviour

Static binary with no `PT_INTERP` or `DT_NEEDED` (as produced with `-static`), and working `unix_chkpwd` / `login` / `sshd`.

### Screenshots

_No response_

### Relevant log output

```console
# readelf on security-wrapper-unix_chkpwd:
  Type:                              EXEC (Executable file)
  INTERP         0x000114 0x00010114 0x00010114 0x00011 0x00011 R   0x1
      [Requesting program interpreter: /usr/lib/ld.so.1]
 0x00000001 (NEEDED)                     Shared library: [libc.so]

# armv7l-unknown-linux-musleabihf-gcc -dumpspecs (GCC 16.2.0):
*link:
... %{static:-Bstatic} ... %{!static: ... %{!shared:-dynamic-linker ...}}
*link_command:
... %{static|shared|r:;pie:-pie} ...
```

### Additional context

Switching back to `-static` on `armv7l` fixes it. Probably worth gating `-static-pie` on platforms whose GCC actually supports it, and asserting no `PT_INTERP`/`DT_NEEDED` in `wrapper.nix` when `stdenv.hostPlatform.isStatic` so silent fallbacks fail at build time. (Upstream GCC `gcc/config/arm/linux-elf.h` is missing `static-pie` in `LINUX_TARGET_LINK_SPEC`.)

### System metadata

- nixpkgs: `1e69be93f90631933f1b6cb823bc985c152d2575` (`nixpkgs-unstable`)
- build/host: `x86_64-linux` -> `armv7l-linux` (Toradex Apalis iMX6Q)
- toolchain: `armv7l-unknown-linux-musleabihf-gcc` 16.2.0, `musl` 1.2.6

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
