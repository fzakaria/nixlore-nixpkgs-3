From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.ms-python.python: pass every propagatedBuildInputs element to buildPythonPath
Date: Sun, 13 Dec 2026 05:00:01 +0000
Message-ID: <601685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213050001.lDvnKD_are0OwjOw2Ik0DmQ4_c6bYT1H7MQDRvccmj0@z>

`postPatch` runs `buildPythonPath "$propagatedBuildInputs"`.  Since buildVscodeMarketplaceExtension enables `__structuredAttrs` (ff6b395f209e, #538285), `$propagatedBuildInputs` expands to the first array element only (debugpy).  `run-jedi-language-server.py` therefore adds only the debugpy site directory to `sys.path` and then imports `jedi_language_server`.

This passes `"${propagatedBuildInputs[*]}"`.

Before (first line of `python_files/run-jedi-language-server.py`, cache.nixos.org output):
```
site.addsitedir(p, k), ['/nix/store/...-python3.14-debugpy-1.8.22/lib/python3.14/site-packages']
```
After (x86_64-linux, local build):
```
site.addsitedir(p, k), ['/nix/store/...-python3.14-debugpy-1.8.22/lib/python3.14/site-packages','/nix/store/...-python3.14-jedi-language-server-0.47.0/lib/python3.14/site-packages','/nix/store/...-python3.14-docstring-to-markdown-0.17/lib/python3.14/site-packages', ...]
```
The fixed path list has jedi-language-server and its 11 dependencies.

Sandbox builds on GitHub runners, Nixpkgs 478c8314389e without (before) and with (after) this commit, x86_64-linux and aarch64-linux:
```
before: run-jedi-language-server.py adds 1 site directory (debugpy)
after:  run-jedi-language-server.py adds 13 site directories (debugpy, jedi-language-server and its 11 dependencies)
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601685
base-commit: e734e28f08cbd1b3b67811d85a177d3cb1d60146
