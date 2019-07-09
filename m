From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pytricia: unstable-2019-01-16 -> 1.0.0
Date: Tue, 09 Jul 2019 08:14:55 +0000
Message-ID: <64470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updating "troubled" repology packages.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
$ nix path-info -Sh ./results/pytho*
/nix/store/s6wk8z69xnmh5i2wwbldw58nxrwid5gc-python2.7-pytricia-1.0.0      94.6M
/nix/store/wdsn2lv2khc6c9inzb04af6ph881wvq1-python3.7-pytricia-1.0.0      96.8M
```
```
$ nix-review wip
...
[1 built, 0.0 MiB DL]
2 package were build:
python27Packages.pytricia python37Packages.pytricia
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64470
base-commit: 6cc7e33ac8ac7b255bd621e8fbfb29c1fd49966e
