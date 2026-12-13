From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildLuarocksPackage: pass every makeWrapperArgs element to wrapProgram
Date: Sun, 13 Dec 2026 05:45:36 +0000
Message-ID: <601705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213054536.Q5FGtiHygYdBFrfTuKeUN7dkjgJuLEoGeLp0hzreA-w@z>

`wrapLuaProgramsIn` builds the wrapper arguments with `local -a user_args="($makeWrapperArgs)"`.  buildLuarocksPackage sets `__structuredAttrs = true`, so `$makeWrapperArgs` expands to the first array element only.  No luarocks package in Nixpkgs sets `makeWrapperArgs` today, so nothing is lost now; a package that sets it would pass only its first element to `wrapProgram`.

This uses the array when `makeWrapperArgs` is an array and the previous string parsing otherwise, the same code as `wrapPythonProgramsIn` in pkgs/development/interpreters/python/wrap.sh.

`wrapProgram` argv, replayed with `makeWrapperArgs = [ "--set" "FOO" "a b" ]`:
```
before: <wrapProgram> <bin/x> <--set>
after:  <wrapProgram> <bin/x> <--set> <FOO> <a b>
```
Rebuilds every buildLuarocksPackage package and their dependents, including neovim-unwrapped, so the target is staging.  Not built on the staging base.

Sandbox builds of `luaPackages.luacheck` with `makeWrapperArgs = [ "--set" "SX1_MARK" "yes" ]` added, on GitHub runners, Nixpkgs 478c8314389e without (before) and with (after) this commit, x86_64-linux and aarch64-linux:
```
before: fails in versionCheckPhase: bin/luacheck: line 50: export: `=': not a valid identifier
after:  builds, versionCheckPhase finds Luacheck: 1.2.0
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601705
base-commit: fe8f03d8fd327ef6020d60cedc582b106dc87897
