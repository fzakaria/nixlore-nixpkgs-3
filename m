From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.chart-studio: init at 1.0.0
Date: Fri, 13 Sep 2019 16:09:52 +0000
Message-ID: <68679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
the `plotly` package moved the `plotly.plotly` functionality into this package, eventually it will be needed by many packages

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
[nix-shell:/home/jon/.cache/nix-review/pr-68679]$ nix path-info -Sh ./results/python*
/nix/store/4nh5xj9vv9wiwnlphhxcqwwyyk3y2km5-python3.7-chart-studio-1.0.0         180.1M
/nix/store/w2g9hv30v00l05qmw8hs8p42g218n6s7-python2.7-chart-studio-1.0.0         185.6M
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68679
2 package were build:
python27Packages.chart-studio python37Packages.chart-studio
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68679
base-commit: 889485bd7d5242404712b3986d7e850106ab09c4
