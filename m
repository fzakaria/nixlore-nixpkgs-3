From: "tri-ler" <tri-ler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octoprint.plugins.octopod: 0.3.18 -> 0.3.21
Date: Sat, 19 Dec 2026 07:19:01 +0000
Message-ID: <604553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604553
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gdombiak/OctoPrint-OctoPod/releases/tag/0.3.21

Assisted-by: Codex (GPT-6)

```console
$ nix-build -A octoprint.tests.plugins.octopod --no-out-link
/nix/store/s76vxv2bs77n46yrz1n2isrra3mykm0k-python3.14-octoprint-plugin-octopod-0.3.21

$ nix-build --no-out-link -E 'let pkgs = import ./. {}; in pkgs.octoprint.tests.plugins.octopod.overridePythonAttrs (old: { doCheck = true; nativeCheckInputs = [ pkgs.octoprint.python.pkgs.pytestCheckHook ]; pythonImportsCheck = [ "octoprint_octopod" ]; })'
Check whether the following modules can be imported: octoprint_octopod
============================== 90 passed in 0.18s ==============================
```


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
GitHub: https://github.com/NixOS/nixpkgs/pull/604553
base-commit: 369988c680749c83d60c0a4ca885c70c53e9824b
