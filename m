From: "fluffy-den" <fluffy-den@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.pyrenderdocapp: init at 0.1.5
Date: Wed, 02 Dec 2026 21:10:19 +0000
Message-ID: <596809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596809
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211019.GNzBghIFF3TPg5MhV2iGRrNF_PSp07WrjrYWgx0i8nM@z>

Add `pyrenderdocapp` 0.1.5.

Depends on #596805 (maintainer entry).

## Packages

- `python3Packages.pyrenderdocapp` 0.1.5, https://github.com/space928/pyRenderdocApp

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [python.section.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (The package ships no binaries; the library is imported and `load_render_doc()` is called.)
  - [x] Ran `nixpkgs-review` on this PR. (2 packages built, 0 failed)
  - [x] [Package tests] at `passthru.tests`. (`api-version`)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Verification

```console
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.pyrenderdocapp'
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.pyrenderdocapp'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.pyrenderdocapp.passthru.tests.api-version'
$ cat $(nix-build --no-out-link -E 'with import ./. {}; python3Packages.pyrenderdocapp.passthru.tests.api-version')
(1, 7, 0)
$ nixpkgs-review rev HEAD -b master --no-shell
2 packages built, 0 failed
```

## Notes

- The bundled `librenderdoc.so` and Windows DLLs are removed, and `postInstall` links `${renderdoc}/lib/librenderdoc.so` instead of vendoring it.
- `doCheck = false` because upstream has no automated suite, only a manual `test.py` that drives a live RenderDoc session. The `passthru.tests.api-version` test loads the library and fails if the symlink is dangling (verified by overriding `postInstall`).

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[python.section.md]: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/tree/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596809
base-commit: a1bcd64d182548dec52583d6cd89410667f49519
