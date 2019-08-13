From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitAndTools.topgit: 0.9 -> 0.19.12
Date: Tue, 13 Aug 2019 12:31:11 +0000
Message-ID: <66562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66562
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing builds that @r-ryantm  fails to upgrade

maintained repo was moved to  https://github.com/mackyle/topgit
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @MarcWeber
```
$ nix path-info -Sh ./result
/nix/store/5710xlh2v4cvql50mvifswl2jicglz3k-topgit-0.19.12        30.9M
$ nix path-info -Sh ./result
/nix/store/j1k5a52id2n24n0dln55c0xswzfkcps0-topgit-0.9    28.2M
```
```
[1 built, 0.0 MiB DL]
1 package were build:
gitAndTools.topGit
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66562
base-commit: 14368b71d03e8605eb3672d3df0ac3a57f530c0b
