From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mdformat-footnote: pin to flit-core_3
Date: Sat, 26 Dec 2026 12:41:15 +0000
Message-ID: <607625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607625
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226124115.5AKZQdIl7fK3Y11QGzV7Dyg8gDOFBc15lqJpFyXThVA@z>

Fixes build failures for `python{`[`314`](https://hydra.nixos.org/build/358635641)`,`[`315`](https://hydra.nixos.org/build/358653834)`}Packages.mdformat-footnote`, due to a [breaking change](https://github.com/pypa/flit/blob/4.2.0/doc/history.rst?plain=1#L81-L83) in `flit` 4 ([downstreamed](https://github.com/NixOS/nixpkgs/pull/591501) then later [merged](https://github.com/NixOS/nixpkgs/pull/601400) in `master` recently).

This is a stopgap until upstream has released their [fix](https://github.com/executablebooks/mdformat-footnote/pull/43), although because their last release was in January, it may be needed for a while (last human activity in September). Revert `flit-core_3` to `flit-core` upon the next release, since it will require `flit` 4.

`pythonRelaxBuildSystem = [ "flit-core" ];` suggested by the tracking issue won't work here as `mdformat-footnote` 0.1.3 still uses `[tool.flit.metadata]`; confirmed to fail with the following error after trying:
```console
pythonRelaxBuildSystemHook: relaxing build requirement: 'flit_core >=2,<4' -> 'flit_core'
...
flit_core.config.ConfigError: The [tool.flit.metadata] table is no longer supported. Switch to the standard [project] table or require flit_core<4 to build this package.
```
Tracking: #607761

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of ~~all binary files, usually in `./result/bin/`~~ **the plugin itself through `mdformat.withPlugins`**.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607625
base-commit: f3c854fa4052557496f5098ed53e4718b414ed56
