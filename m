From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 04:46:23 +0000
Message-ID: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114044623.9t-pgCFg2ls_eRr9RmMJkIcP5j5wAGt9XuF-7J2mfTo@z>

Linux 7.3 added bpf-backed binfmt_misc handlers ([docs](https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers), [series](https://lore.kernel.org/linux-fsdevel/20260711-binfmt-misc-bpf-v2-v2-0-d6591ceaf207@gmail.com/)): a `B` entry hands matching and interpreter selection to a BPF struct_ops program. This PR uses that to run relocatable executables whose ELF loader or `#!` interpreter is named relative to the executable with `$ORIGIN`.

It is the runtime half of relocatable binaries. #534339 is the build half: it makes patchelf/auto-patchelf emit `$ORIGIN`-relative RPATHs.

### Changes

- `boot.binfmt.registrations.<name>.recognitionType = "bpf"` plus `bpfHandler`, and `boot.binfmt.bpfHandlers.<name>.object`. A `binfmt-bpf-handlers.service` runs `bpftool struct_ops register` before `systemd-binfmt.service`, which `Requires` it, so a restart re-creates the entries against the new handlers.
- `boot.binfmt.relocatable.enable` registers two handlers from the new `kernelPackages.binfmt-origin`. The package is compiled against that kernel's BTF via `ebpf-headers`, and the option asserts Linux >= 7.3 and requires `CONFIG_BINFMT_MISC_BPF=y`.
  - `elf_origin`: native ELF64 binaries whose loader is `$ORIGIN/...` in `PT_INTERP`, or in a `PT_INTERP_ORIGIN` program header next to an absolute `PT_INTERP`. The second form keeps the binary working on kernels without the handler. The binary runs as a native exec with the resolved loader substituted (`BPF_BINPRM_LOADER`), so argv, `/proc/self/exe` and `AT_SECURE` are unchanged.
  - `script_origin`: `#!$ORIGIN/... [arg]` on line 1, or on line 2 below an ordinary absolute `#!` line, optionally behind one comment token (`-- #!$ORIGIN/...`). The line-2 form keeps scripts working without the handler. Design discussion: https://discourse.nixos.org/t/designing-relocatable-shebangs/80755
- `PT_INTERP_ORIGIN` has no agreed `p_type` yet. It defaults to `0x6f726967` ("orig", inside `PT_LOOS..PT_HIOS`) and is exposed as `boot.binfmt.relocatable.ptInterpOriginType` until one is settled.

### Open questions

- The `p_type` value, and whether the name should be `PT_INTERP_ORIGIN` or something more generic, since Bazel and GNOME OS have shown interest.
- The line-2 shebang form differs from the `#!\t ` marker proposed on Discourse. It uses an explicit `#!$ORIGIN/` on line 2 instead of magic whitespace.

### Testing

`nixosTests.binfmt-relocatable` copies a binary, its `ld.so` and libc, and several scripts out of the store, moves the directory, and checks each case. It also checks the line-1 fallback with the script handler disabled, and a `systemd-binfmt` restart.

`nix-build -A nixosTests.binfmt-relocatable` passes on x86_64-linux with Linux 7.3.4. aarch64-linux has only been evaluated, not run.

AI disclosure: written with Claude Code (claude-opus-5-5). I reviewed the BPF programs, module and test, and the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587965
base-commit: 269b213e51c4533f334c48a022f6739ddfde695a
