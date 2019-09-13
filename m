From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.zeep: fix pytest5 tests
Date: Fri, 13 Sep 2019 16:06:47 +0000
Message-ID: <68677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
help with #68361 for the sunpy package (which is still broken for other reasons)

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

cc @
```
[1 built (1 failed), 5 copied (0.6 MiB), 0.1 MiB DL]
error: build of '/nix/store/f9yzaamv7bmdlrh8690sgchk2v6p6gjh-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68677
1 package failed to build:
python37Packages.sunpy

2 package were build:
python27Packages.zeep python37Packages.zeep
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-68677]$ nix path-info -Sh ./results/python*
/nix/store/61zhdgngpz777ygysxjgz6vm3z7rfln2-python3.7-zeep-3.4.0         122.8M
/nix/store/lf0dhdr5yanbl1pv86n6dcs27x3k7r80-python2.7-zeep-3.4.0         117.2M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68677
base-commit: 889485bd7d5242404712b3986d7e850106ab09c4
