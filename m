From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Sun, 08 Sep 2019 06:27:53 +0000
Message-ID: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Before this change, `buildRustCrate` always called `rustc` with
```
--extern libName=[...]libName[...]
```
However, Cargo permits using a different name under which a dependency
is known to a crate. For example, rand 0.7.0 uses:
```toml
[dependencies]
getrandom_package = { version = "0.1.1", package = "getrandom", optional = true }
```
Which introduces the `getrandom` dependency such that it is known as
`getrandom_package` to the rand crate. In this case, the correct `extern`
flag is of the form
```
--extern getrandom_package=[...]getrandom[...]
```
which is currently not supported. In order to support such cases, this
change introduces a `crateRenames` argument to `buildRustCrate`. This
argument is an attribute set of dependencies that should be
renamed. In this case, `crateRenames` would be:
```
{
  "getrandom" = "getrandom_package";
}
```
The `extern` options are then built such that if the `libName` occurs as
an attribute in this set, it value will be used as the local
name. Otherwise `libName` will be used as before.

This change should not affect existing derivations that use `buildRustCrate` --
an empty attrset is used for crateRenames when this argument is not provided,
applying the old behavior.

Please review very carefully, I have never looked at the `buildRustCrate`
code before ;).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

ping @P-E-Meunier @kolloch

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68296
base-commit: 6756cc540826b48d7c91ffec3657f14fe3eb5185
