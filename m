From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zpaq: fix version and pull from github
Date: Wed, 10 Jul 2019 20:08:58 +0000
Message-ID: <64604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64604
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Repology didn't like we were missing the "." between major and minor.](https://repology.org/project/zpaq/versions#nix_unstable)

The repo was also migrated to git and is using it for releases, so transfered to pulling from github.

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

---
```
$ nix path-info -Sh ./result
/nix/store/i5b30y5plwgblzl8mfgcnnnb4ql57f35-zpaq-715      32.7M
$ nix path-info -Sh ./result
/nix/store/v0i0wf7w6aqq3m8v5zqxc55xyapkck3x-zpaq-7.15     32.7M
```
```
$ nix-review wip
...
[1 built, 0.0 MiB DL]
1 package were build:
zpaq
```
```
$ ./result/bin/zpaq
zpaq v7.15 journaling archiver, compiled Jan  1 1970
Usage: zpaq command archive[.zpaq] files... -options...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64604
base-commit: f5702549bc76705eba73ff350f3686f84fdc24eb
