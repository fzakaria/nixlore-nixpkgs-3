From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mycelium-map: init at 0.5.0
Date: Thu, 19 Nov 2026 17:45:57 +0000
Message-ID: <590533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590533
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119174557.23-ys4zjqLll3S3jHW9sBhyiIBPV7xumeDV-ASsVOC0@z>

Adds `mycelium-map`, a static analysis tool that maps the connections in a codebase. Rust core with a PyO3 extension module and a click CLI, built with maturin and `rustPlatform`.

Exposed twice. `python3Packages.mycelium-map` gives you the importable module, and `buildPythonPackage` installs the console script along with it. The top-level `mycelium-map` is a `toPythonApplication` reference in `pkgs/by-name/my/mycelium-map/package.nix`, which is where the python packaging docs put application references; the library expression stays under `pkgs/development/python-modules` because by-name does not take `python3Packages.callPackage`. Dropping the `python-packages.nix` entry breaks both attributes, dropping the by-name reference breaks only the top-level name.

Source is the GitHub tag, not the PyPI sdist. The sdist ships the crate test sources but not `tests/fixtures`, which two of those tests pull in with `include_str!("../../../tests/fixtures/...")`, so `cargo test` cannot compile from it. The tag carries both.

Upstream requires Python 3.12 or newer, so the package is marked broken below that. Without the restriction every interpreter set in the tree gets an attribute, which includes ones upstream doesn't support.

Homepage: <https://github.com/ScottRBK/mycelium>
Changelog: <https://github.com/ScottRBK/mycelium/releases/tag/v0.5.0>

## Testing
```
$ nix-build -A mycelium-map && ./result/bin/mycelium-map --help
/nix/store/dpdx34i4fm66vk0hbxz16g8fln4hc5wv-python3.14-mycelium-map-0.5.0
Usage: mycelium-map [OPTIONS] COMMAND [ARGS]...

  Mycelium - Map the hidden network of connections in your codebase.

Options:
  --help  Show this message and exit.

Commands:
  analyze  Analyse a source code repository and produce a structural map.
  export   Export a saved analysis map as Mermaid class diagrams in...
$ nix-build -A python3Packages.mycelium-map
/nix/store/rzz4rddg0irjsw95zjjf80hfb25jd5bq-python3.14-mycelium-map-0.5.0
```
The check phase runs `cargo test --workspace`, 531 passed and 0 failed across 22 suites, then `pytest tests/test_bindings.py`, 10 passed, then `pytest tests/test_checkpoint_exports.py` against the installed CLI through `MYCELIUM_BIN`, 2 passed, then the CLI's `--help`, which imports the extension and so proves the module got built and linked.

Ran the CLI against its own source tree, which carries fixtures in nine languages. 202 files, 1711 symbols, 2401 calls, 100 communities, 75 processes. `export` gave 36 Mermaid class diagrams.

The module side I checked separately: in a `python.withPackages` env it resolves from that env's own site-packages and `mycelium.version()` says `0.5.0`. `patchelf --print-needed` on `_mycelium_rust.abi3.so` lists libgcc, libm, libc and the loader, with no libpython, and it imports under 3.12 and 3.14.

## Notes for reviewers

`platforms` is unrestricted on purpose. Upstream ships abi3 wheels for Linux, macOS and Windows. I only built x86_64-linux.

`tests/check_wheel.py` doesn't run. It wants `uv` and a built wheel. That's the only test file in the tag the check phase skips.

Building doesn't require network. Rust deps come from `fetchCargoVendor`, and the Python side is `click` and `rich`.

## AI disclosure

My LLM and I wrote the packaging based on the nix flake which was recently contributed upstream, and a second pass verified it, both on opencode-go/deepseek-v4.1-flash and Qwen3.8-Flash-Yamz models were used in the process. Afterwards, I proof-read it, and I ran the checks above.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590533`
Commit: `4e3a20f4478091b922dfb388e8820ebb2cec1ae0`

---
### `x86_64-linux`

  ✅ 3 packages built:

- mycelium-map
- python314Packages.mycelium-map
- python313Packages.mycelium-map

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590533
base-commit: 41f3c7352567c9ff7b2a8129db09d7572216e0ad
