From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.textacy: 0.6.3 -> 0.9.1
Date: Wed, 04 Sep 2019 08:34:23 +0000
Message-ID: <68093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
textacy enabled support for scikitlearn>=0.21 with https://github.com/chartbeat-labs/textacy/issues/260, so it can now be added back.

changelog: https://github.com/chartbeat-labs/textacy/releases

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rvl

it has matpotlib, scipy, scikitlearn, it's a big closure
```
# it was broken before
$ nix path-info -Sh ./result
/nix/store/qv94zfd077rqs4pf9l0w2wm6aw57ff1k-python3.7-textacy-0.9.1      783.4M
```
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68093
1 package were build:
python37Packages.textacy
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68093
base-commit: afa6c910a9bae89064d8de3e734b61b78a61f97f
