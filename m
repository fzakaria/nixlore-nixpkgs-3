From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.systems: set rust.platform.target-has-atomic as rustc does
Date: Sat, 19 Dec 2026 16:33:01 +0000
Message-ID: <604722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604722
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> Draft. Per the [automation/AI policy], the code was written with Claude Code (Claude Opus 5.5) and the commits carry `Assisted-by:` trailers. This description has no LLM-written summary yet. The author will write one before marking the PR ready.

- Follows the approach of #531986 (`rust.platform.env`, a table scraped from rustc).
- Motivation: https://github.com/nix-community/crate2nix/pull/552 (crate2nix estimates `target_has_atomic` because nixpkgs has no data on it).
- New attribute: `rust.platform.target-has-atomic`, e.g. `[ "8" "16" "32" "64" "ptr" ]`.
- Table: `lib/systems/rustc-target-has-atomic.nix`, from rustc 1.99.1 (`rust.packages.prebuilt.rustc`), one line per target. Targets without values are omitted.
- Lookup: custom target spec (`.json`) → derived from `max-atomic-width`, `min-atomic-width`, `target-pointer-width`, `atomic-cas` → otherwise the table → otherwise `[ ]`.
- `buildRustCrate`: `CARGO_CFG_TARGET_HAS_ATOMIC=8,16,32,64,ptr`, unset when empty.

Generation script (also in the file):

```bash
#!/bin/bash
rustc --print target-list | while read -r target ; do
    atomic=$(rustc --print cfg --target "$target" | sed -n 's/^target_has_atomic="\(.*\)"$/\1/p' | sort -V | paste -sd , -)
    [[ -z "$atomic" ]] && continue
    [[ "$target" =~ ^[A-Za-z_][A-Za-z0-9_-]*$ ]] || target="\"$target\""
    printf '  %s = "%s";\n' "$target" "$atomic"
done
```

Tested:

```console
$ nix-instantiate --eval --strict lib/tests/systems.nix
[ ]
$ nix-build --argstr system x86_64-linux -A tests.buildRustCrate.test
```

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/604722
base-commit: 095f32d182d3ed18cc2918bff1c6fbbc1174d2a5
