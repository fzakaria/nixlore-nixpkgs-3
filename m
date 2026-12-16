From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] obs-studio: clean up and modernise
Date: Wed, 16 Dec 2026 06:31:34 +0000
Message-ID: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216063134.y1QikpY48kVFH56x0Pe2A9w2YAqy6yV9Kr7iqUeEnAA@z>

This whole cleanup was about modernising a bunch of OBS' derivation, as well as adding tests to just catch potential edge cases with new plugins, should hopefully make the experience of adding and maintaining plugins much more helpful as well

- `obs-studio`:
	- enable `strictDeps` and `structuredAttrs`, and AJA support
	- move the runtime libraries from `LD_LIBRARY_PATH` in the wrapper to the RUNPATH of OBS's libraries and modules: `libobs-opengl`, which `libobs` opens from `$out/lib`, `libvlc` and `libGL`
	- always add the driver's runpath with `autoAddDriverRunpath`, so NVENC and CUDA are found without `cudaSupport`, which now only warns. Closes #593181
	- take every file of CEF out of fixup and link it back, instead of a fixed list
	- add `jackSupport` and `vlcSupport`
	- add `passthru.plugins` (obs-studio-plugins built against this OBS), `passthru.withPlugins`, and tests: the NixOS test and OBS with every plugin for the platform
- `wrapOBS`:
	- use `makeBinaryWrapper`, pname and version, also describe both plugin layouts in the breadcrumb README.
- `obs-studio-plugins`:
	- test that OBS loads each plugin. Every plugin gets `passthru.tests.obs-studio`, which starts OBS with it on Xvfb and Mesa's software renderer, and fails if a module fails to open or none of the plugin's modules is loaded.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [X] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603079
base-commit: dab4bb3309c761dbe4c8fec6626053983fe8159c
