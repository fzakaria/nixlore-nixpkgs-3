From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libumem: init at 4.1.0
Date: Sat, 10 Oct 2026 02:59:42 +0000
Message-ID: <572332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572332
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010025942.Dpcx8SI_6OcAxUKDy3hf0oVgAPyqBc23gzIIbVFjmb8@z>

## Things done

New package: [libumem](https://codeberg.org/gregburd/libumem) 4.1.0, CDDL-1.0.

libumem is the userspace slab allocator first shipped in Solaris 9 and now the
default allocator on Solaris and illumos, ported to Linux, Windows and
BSD-family systems (the OmniTI "portableumem" lineage plus Joyent's SmartOS
work).

Beyond the allocator it provides memory-debugging facilities selected through
the `UMEM_DEBUG` environment variable — an audit trail of allocation stacks,
redzones, guard pages — plus the `umem(1)` runtime introspection tool,
`umemctl`, `umem_dump_reader`, and GDB and LLDB command modules. It can be
linked against directly or preloaded as `libumem_malloc.so`, which makes it
usable against a program that was not built for it.

Notes on the derivation, for reviewers:

- The archive ships no generated `configure`, so `preConfigure` runs
  `./autogen.sh`; autoconf/automake/libtool are present for that.
- `postInstall` removes the libtool archives per nixpkgs convention. The
  installed pkg-config file is the supported interface.
- **`doCheck = false`, deliberately and with a caveat I would rather state than
  hide.** The test suite hangs inside the Nix sandbox. It is green when run
  directly (8/8), so the hang is specific to the sandboxed environment and has
  not been root-caused upstream. Leaving `doCheck` on wedges the build rather
  than catching anything, so a successful build here is a compile result, not a
  correctness result. I am the upstream maintainer and will enable it once the
  hang is diagnosed.

`platforms` is `unix`: the source supports Linux, the BSDs, Darwin and
illumos. I have built and exercised it on x86_64-linux only, noted below.

This also adds a maintainer entry for `gburd` (me).

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: build on Linux
- [ ] For Linux: build on just created VM
- [x] Tested, as applicable:
  - `result/bin/umem --help` prints its usage
  - `out` contains umem, umemctl, umem_dump_reader and both
    libumem.so / libumem_malloc.so
  - `dev` contains the public headers (umem.h, umem_arena.h, umem_hooks.h,
    umem_inspect.h, umem_own.h, umem_profile.h, umem_stacktrace.h, sys/) and
    lib/pkgconfig
  - no `.la` files and no `/build` path references in the output
- [x] Tested compilation of all packages that depend on this change
  - new leaf package; nothing in nixpkgs takes it as an input yet
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](../blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572332
base-commit: 0cee6982253130c44eb027b24e18f14d0b52c008
