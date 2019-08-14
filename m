From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging]bash-completion: 2.8 -> 2.9
Date: Wed, 14 Aug 2019 01:18:02 +0000
Message-ID: <66599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
update packages @r-ryantm  cannot.

Changelog located: https://github.com/scop/bash-completion/blob/master/CHANGES

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti

not really sure how to test this
```
$ nix path-info -Sh ./result
/nix/store/r7zq02r87ixkv6lb0ip2014ydn6ii2dz-bash-completion-2.9  965.6K
$ nix path-info -Sh ./result
/nix/store/lrvfslpvawf7q54bgwbi1msskklmg7p6-bash-completion-2.8  913.1K
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66599
base-commit: a74f98051b461e83ebdd871f0023f28f38167e9d
