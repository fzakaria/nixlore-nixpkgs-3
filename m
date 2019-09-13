From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackage.cli-helpers: disable python2 tests
Date: Fri, 13 Sep 2019 21:49:05 +0000
Message-ID: <68708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#68361

There's an import error with the `backports` namespace. I tried to even add the `__path__ = pkg.extend(__path__,__name)` hack to the affected backports packages, but it still didn't work (but worked using nix-shell). It was weird. Decided to just check on python3 since python2 is EOL in 3.5 months.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68708
1 package were build:
python27Packages.cli-helpers
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68708
base-commit: ef378f7ffa9c3e7a9a0550c68334dad4c606ac85
