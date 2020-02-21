From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wireguard: fix wireguard service as well after it got upstreamed
Date: Fri, 21 Feb 2020 23:46:37 +0000
Message-ID: <80758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80758
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`wireguard` is either a package or `null`, depending on kernel version.

Source:
https://github.com/NixOS/nixpkgs/blob/74e9b1753dd3188790abf6445cd51d9bced5eb25/pkgs/top-level/all-packages.nix#L16649

Error:
```
building Nix...
building the system configuration...
error: The option value `boot.extraModulePackages.[definition 2-entry 1]' in `/nixpkgs/nixos/modules/services/networking/wireguard.nix' is not of type `package'.
```

###### Things done
built local config and checked connectivity

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80758
base-commit: f545816c6217174fe079b03d6a6b8ad0b3162d20
