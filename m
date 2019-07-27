From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] idrisPackages.sdl2: 2018-01-19 -> 0.1.1
Date: Sat, 27 Jul 2019 09:16:19 +0000
Message-ID: <65461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65461
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest release which unbreaks the package.

I'm happy to help maintain this package as I wrote the upstream package.

The previous version was broken but the current closure size is:

```sh-session
$ nix path-info -S -f . idrisPackages.sdl2
/nix/store/qwb0d8qh5mxfgrspjp0knlahfpkpy0kd-idris-sdl2-0.1.1        7096224
```

###### Motivation for this change

The package was set to `broken = true`. This change unbreaks it.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @brainrape

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65461
base-commit: b515a14c8fc07c86808a523e8edf80fc6d091fdd
