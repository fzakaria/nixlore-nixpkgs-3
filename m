From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] meta: expose availability flags in derivation metadata
Date: Sun, 19 Apr 2020 10:27:27 +0000
Message-ID: <85545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85545
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's not possible to determine the reason why a package is
unavailable without evaluating nixpkgs multiple times with different
settings. eg.

    nix-repl> :p android-studio.meta
    { available = false; broken = false; unfree = true; unsupported = true; ... }

The following snippet is an example that uses this information to query
the availability information of all packages in nixpkgs, giving an
overview of all the packages currently marked as broken, etc.
```nix
{ pkgs }:

with import <nixpkgs/lib>;

let

  mapPkgs =
    let mapPkgs' = path: f: mapAttrs (n: v:
      let result = builtins.tryEval (v ? meta); in
      if !result.success then {} else
      if isDerivation v then f (path ++ [n]) v else
      if isAttrs v && v.recurseForDerivations or false then mapPkgs' (path ++ [n]) f v else
      {}
    );
    in mapPkgs' [];

  getMeta = path: drv:
    if drv.meta ? available then
      let meta = {
        pkg = concatStringsSep "." path;
        inherit (drv.meta) broken unfree unsupported insecure;
      };
      in builtins.trace meta.pkg meta
      else {};

  metaToList = attrs: flatten (map (v: if v ? pkg then v else metaToList v) (attrValues attrs));

in metaToList (mapPkgs getMeta pkgs)
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85545
base-commit: d4d6d26588de50957d8723b219007b0b35f346d5
