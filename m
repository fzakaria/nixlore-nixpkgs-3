From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.cufflinks: 0.15 -> 0.16
Date: Wed, 02 Oct 2019 03:44:39 +0000
Message-ID: <70220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken on master with:
```
$ nix-build -A pythonPackages.cufflinks
...
ImportError:
The plotly.plotly module is deprecated,
please install the chart-studio package and use the
chart_studio.plotly module instead.
```
so I did the following:
 - Added the chart-studio package
 - Added patch which gave support to the new plotly version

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

closure includes numpy, expected to be large:
```
$ nix path-info -Sh ./result
/nix/store/r48nwnlgvv45fy6f0qar7lklflc59hfi-python2.7-cufflinks-0.16     564.8M
```
```
[3 built, 2 copied (37.1 MiB), 7.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70220
4 package were build:
python27Packages.chart-studio python27Packages.cufflinks python37Packages.chart-studio python37Packages.cufflinks
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70220
base-commit: 8d440b5e591947308f96de43e0b3b5c9d4133d91
