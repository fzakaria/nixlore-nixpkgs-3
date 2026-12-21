From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] linux/kernel: port make config driver from Perl to Python
Date: Mon, 21 Dec 2026 23:11:46 +0000
Message-ID: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231146.yX7gJ0HM66_TcNQ843ZmgchBOVM3SbGERyAiu28j0hE@z>

## Things done

Perl generator expanded the architecture defconfig and answered interactive `make config` prompts twice. The first step recorded computed defaults in `.config`. On the next pass Kconfig treated those values as user choices, even when Nixpkgs changed their dependencies.

For example, Linux 7.4 defines the boolean `SND_SEQ_UMP` with a default of `SND_UMP`.

| Option | Before | After |
|---|---|---|
| `SND_UMP` | m | m |
| `SND_SEQ_UMP` | n | y |
| `SND_SEQ_UMP_CLIENT` | absent | m |

Resolving defaults after applying Nixpkgs settings allows Kconfig to enable dependent options correctly.

- Replace interactive Perl prompt parsing with a Python 3 generator.
- Merge architecture defconfigs and Nixpkgs settings before Kconfig resolves dependencies and defaults.
- Reduce ordinary configuration generation to one Kconfig invocation.
- Preserve structured strings and validate hexadecimal, zero and empty values correctly.
- Distinguish unknown symbols from disabled options omitted by Kconfig.
- Support transitional symbols without automatically enabling legacy drivers.
- Deprecate string `extraConfig` in favor of `structuredExtraConfig`. Existing configurations remain supported.
- Share kernel patches and toolchain flags, reduce configuration build dependencies and simplify kernel source installation.

## Preserving architecture defaults

When an override selects an unavailable choice member, Kconfig falls back to the original defconfig selection.

Linux 6.11 and newer prioritize visible choices in input order. Older kernels receive a compatibility patch. Conflicting explicit overrides still fail validation.

## Testing

The generator tests can be run with:

```sh
nix build -f . linux_latest.tests.generateConfig 
```

To test configuration generation independently of kernel compilation:

```sh
nix build -f . linux_latest.configfile 
```

Codex assisted with the implementation, tests and configuration comparison.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (only linux_latest kernel, but tested many configfiles with different kernels and architectures)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605757
base-commit: 8282eef7503538b98123cdb4ce8039e261d340c8
