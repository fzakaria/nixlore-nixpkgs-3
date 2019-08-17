From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass-otp: 1.1.1 -> 1.2.0
Date: Sat, 17 Aug 2019 18:04:49 +0000
Message-ID: <66776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66776
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to specify `BASHCOMPDIR` in `$out` to keep things pure.

###### Motivation for this change

`pass-otp` has been outdated since november 2018 apparently.

###### Things done

I bumped this because the build failed on my machine, a mac. It still fails so I haven't been able to test the changes. The previous version worked fine on another mac so I think the build failure is specific to my machine.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

EDIT: Managed to build it on another mac. And it generated an otp just fine.
P.s.: Should I add myself as a maintainer? If I'm using this anyway I don't mind keeping it up to date.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66776
base-commit: 2ca09a94be5182c8f8cc688eaded558d827312f1
