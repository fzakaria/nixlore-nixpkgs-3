From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.boltztrap2: 19.1.1 -> 19.7.3
Date: Mon, 05 Aug 2019 08:22:26 +0000
Message-ID: <66035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66035
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken on master while reviewing #66023

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[3 built, 4 copied (19.1 MiB), 3.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66035
1 package were build:
python37Packages.boltztrap2
```
```
./results/python37Packages.boltztrap2/bin/btp2 --help
you can install pyfftw to get better FFT performance
vtk not found. The 'fermisurface' command will be disabled
usage: btp2 [-h] [-v] [-n NWORKERS] [-V] command [options] ... ...
```
bunch of scientific libraries, large closure is expected.
```
$ nix path-info -Sh ./results/python37Packages.boltztrap2
/nix/store/l2cyqahdg6m9z8j4lmlzy1dwlkf3k7mf-python3.7-BoltzTraP2-19.7.3  551.6M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66035
base-commit: 5765f22879c2f94f559b52f9e8d516d55e439c47
