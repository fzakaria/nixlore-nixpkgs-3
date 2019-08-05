From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotnetPackages.Nuget: 3.4.3 -> 4.9.1
Date: Mon, 05 Aug 2019 22:24:35 +0000
Message-ID: <66131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66131
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Required to build msbuild without silly workarounds to do `nuget restore` successfully. Packages added with older `nuget add` are then not found by newer nuget that is used in the msbuild build scripts.

There are newer versions of nuget, just not in the mono/nuget-binary repo from which this package was originally built. The downloads from https://www.nuget.org/downloads ran for me in mono just fine, but I did not test extensively, so I'll stick to mono/nuget-binary for now.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66131
base-commit: f8d83938a757b26802535af14ab1281d369f0fe4
