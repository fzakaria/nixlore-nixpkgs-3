From: "DAOLOGE" <DAOLOGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenvAdapters.useWildLinker: pulls minimal-bootstrap toolchain via inherited disallowedRequisites and stage-4 bintools
Date: Wed, 30 Dec 2026 05:17:40 +0000
Message-ID: <609290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609290
X-GitHub-Login: DAOLOGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Using `stdenvAdapters.useWildLinker stdenv` on `x86_64-linux` pulls a large chunk of the `minimal-bootstrap` toolchain (e.g. `gcc-4.6.4`, `gcc-16.2.0-src`, `mes-libc`) just to build a small single-file C++ shared library with `wild`.

Two issues compound here:

1. `stdenv.override` adapters (`useWildLinker`, `useMoldLinker`, `overrideCC`, and `overrideInStdenv` in `pkgs/stdenv/adapters.nix`) set `allowedRequisites = null`, but leave `disallowedRequisites` intact. On `x86_64-linux`, `pkgs/stdenv/linux/default.nix:726` sets `disallowedRequisites = stage0.disallowedInFinalStdenv` (71 `minimal-bootstrap` paths). Because Nix/Lix turns `disallowedRequisites` into build-time `inputDrvs` (NixOS/nix#4629), any uncached overridden `stdenv-linux.drv` forces all 71 paths to be realized; the other adapters carry the same 71 entries and only avoid fetching them when Hydra happens to have cached their output.

2. Even with `disallowedRequisites = []`, `useWildLinker` overrides `prev.cc.bintools`, whose `binutils-wrapper` is built with `bootstrap-stage4-stdenv-linux-no-cc`, which still pulls `bootstrap-stage0-glibc-minimal-bootstrap` and `gcc-16.2.0-src`.

### Steps to reproduce

1. Run the `nix-build --dry-run` command in Minimal reproducer below on `x86_64-linux`.
2. Notice it tries to fetch dozens of `minimal-bootstrap` paths (inspecting `stdenv-linux.drv` shows 88 `inputDrvs` / 71 `disallowedRequisites`).
3. Re-run with `.override { disallowedRequisites = []; }`: `inputDrvs` on `stdenv-linux.drv` drops from 88 to 17, while `binutils-wrapper` still pulls `bootstrap-stage4-stdenv-linux-no-cc` and its closure (see log output below).

### Minimal reproducer

```nix
nix-build --dry-run -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/cdaea047fcab9e534ffff5011e32872ec500665d.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.stdenvAdapters.useWildLinker pkgs.stdenv'
```

### Expected behaviour

Using `stdenvAdapters.useWildLinker stdenv` should only need the final toolchain and `wild`, without pulling `minimal-bootstrap` stage0–stage4 artifacts.


### Screenshots

_No response_

### Relevant log output

```console
# Default: stdenvAdapters.useWildLinker stdenv (88 inputDrvs, 71 disallowedRequisites)
these 3 derivations will be built:
  /nix/store/...-binutils-wrapper-2.46.1.drv
  /nix/store/...-gcc-wrapper-16.2.0.drv
  /nix/store/...-stdenv-linux.drv
these 65 paths will be fetched (308.10 MiB download, 1752.02 MiB unpacked):
  ...
  /nix/store/...-bootstrap-stage0-glibc-minimal-bootstrap
  /nix/store/...-bootstrap-stage4-stdenv-linux-no-cc
  /nix/store/...-gcc-4.6.4
  /nix/store/...-gcc-10.4.0
  /nix/store/...-gcc-16.2.0-src
  /nix/store/...-mes-libc-0.27.1
  /nix/store/...-mescc-tools-1.9.1
  ...

# With .override { disallowedRequisites = []; } (17 inputDrvs, 0 disallowedRequisites)
these 3 derivations will be built:
  /nix/store/...-binutils-wrapper-2.46.1.drv
  /nix/store/...-gcc-wrapper-16.2.0.drv
  /nix/store/...-stdenv-linux.drv
these 26 paths will be fetched (213.98 MiB download, 1217.51 MiB unpacked):
  (25 of these 26 paths come from bootstrap-stage4-stdenv-linux-no-cc: 213.46 MiB download, 1214.55 MiB unpacked)
```

### Additional context

Related Nix issue: NixOS/nix#4629.

Workaround for a single derivation: keep stock `stdenv.mkDerivation` and pass `-B${pkgs.wild}/bin -fuse-ld=wild` directly to `$CXX` (using `pkgs.wild`'s existing `ld-wrapper`), which pulls nothing from `minimal-bootstrap`.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
- nix version: `nix (Lix, like Nix) 2.96.0`
- nixpkgs rev: `cdaea047fcab9e534ffff5011e32872ec500665d`

### Notify maintainers

@RossSmyth @philiptaron @llakala

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609290
