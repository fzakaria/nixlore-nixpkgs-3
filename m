From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustCrate: Allow version specific dependency renaming + parameter doc
Date: Fri, 03 Apr 2020 11:22:01 +0000
Message-ID: <84179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84179
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows version specific crate renames:
   
```nix
pkgs.buildRustCrate {
  # ...
  crateRenames = {
     my_crate_name = [
         { version = "1.2.3"; rename = "my_alternative_name01" ; }
         { version = "3.2.3"; rename = "my_alternative_name03" ; }
     ];
     # ...
   };
```

I also documented all buildRustCrate parameters.

###### Motivation for this change
   
This roughly corresponds to the following snippet in Cargo.toml:
   
   ```toml
   [dependencies]
   my_alternative_name01 = { package = "my_crate_name", version = "0.1" }
   my_alternative_name03 = { package = "my_crate_name", version = "0.3" }
   ```
   
 Including multiple versions of a crate is very popular during   ecosystem transitions, e.g. from futures 0.1 to futures 0.3.

Corresponding issue in crate2nix: https://github.com/kolloch/crate2nix/issues/83

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s) `nix build -f . buildRustCrateTests`
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions 
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) (See above)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84179
base-commit: 0888749180dfc957243024a7168759caef1a610e
