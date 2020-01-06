From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "python: gym: 0.15.3 -> 0.15.4"
Date: Mon, 06 Jan 2020 11:15:26 +0000
Message-ID: <77049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken, froze/renamed it to prevent accidental bumpage

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

failures broken on master
```
[6 built (8 failed), 116 copied (608.5 MiB), 83.3 MiB DL]
error: build of '/nix/store/8jaxndxgs52ymddx8ac66333gygmlyd4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77049
4 package failed to build:
python37Packages.baselines python37Packages.rl-coach python38Packages.baselines python38Packages.rl-coach

5 package built:
python27Packages.gym python37Packages.gym python37Packages.roboschool python38Packages.gym python38Packages.roboschool
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77049
base-commit: cc624090679bdbf7913c273a1df0e143e6089e96
