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
Message-ID: <20261221231146.zWQG2ugKuCsZbPYbTxTOdPvbSbtA_wC92KRbijW6M8M@z>

## Things done

Perl generator expanded the architecture defconfig and answered interactive `make config` prompts twice. The first step recorded computed defaults in `.config`. On the next pass Kconfig treated those values as user choices, even when Nixpkgs changed their dependencies.

For example, Linux 7.4 defines the boolean `SND_SEQ_UMP` with a default of `SND_UMP`.

| Option | Before | After |
|---|---|---|
| `SND_UMP` | m | m |
| `SND_SEQ_UMP` | n | y |
| `SND_SEQ_UMP_CLIENT` | absent | m |

Resolving defaults after applying Nixpkgs settings allows Kconfig to enable dependent options correctly.

[Download the interactive Linux 7.4 Kconfig comparison across six architectures (ZIP)](https://gist.github.com/qweered/743c749ab14c801c109a32cdeb054815/archive/23227b6b8579bdbd4faa2cfa0c43231e85004953.zip)

Extract the archive and open `top-six.html` in your browser. [View the HTML source on GitHub](https://gist.github.com/qweered/743c749ab14c801c109a32cdeb054815).

Also deprecated string `extraConfig` in favor of `structuredExtraConfig` 

For other changes see individual commits.

- Closes: #59914 — Removes the interactive prompts that could repeat and flood the log with EOF errors.
- Closes: #88073 — Lets Kconfig resolve dependencies after applying overrides while preserving automatic module selection.
- Closes: #521048 — Accepts `n` for known booleans and tristates omitted from `.config`. Still reports a mismatch if Kconfig forces the option on.
- Closes: #592167 — Supersedes the proposed `ignoreMissingN` flag. The check applies automatically and still catches unknown symbols.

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
