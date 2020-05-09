From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib: add makeOverridableWithName + build*Package overrides
Date: Sat, 09 May 2020 14:54:53 +0000
Message-ID: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Improve the extensibility of language specific package builders.

Some of current `build*Package` functions support more overriding capabilities than others:
- `buildPythonPackage` supports overriding packages via `makeOverridable` and `overridePythonAttrs`
- `buildLuarocksPackage` and `buildRubyGem` support overriding packages via `makeOverridable`
- `buildRustPackage` and `buildPerlPackage` supports no overriding

In theory `makeOverridable` should be enough to make a builder function overridable, but in practice this doesn't always work, because another `callPackage` might shadow the wanted `override` function.

`buildPythonPackage` works around this by providing a `overridePythonAttrs` function which is essentially a `override` with a custom name.

###### Things done

This PR adds a `lib.makeOverridableWithName` function, which is just `lib.makeOverridable` with a additional named `override` function.

It also adjusts the `build*Package` functions that I'm familiar with to use the new helper.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87394
base-commit: 69c6d18ae4e71537649a83ac41ca66864f257ce8
