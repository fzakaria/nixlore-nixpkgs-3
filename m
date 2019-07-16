From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.knack: 0.6.2 -> 0.6.3
Date: Tue, 16 Jul 2019 09:40:22 +0000
Message-ID: <64886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Finally figured out why /home-shelter was coming up in tests after more time rummaging around the builders. Decided to fix the tests after i saw #64882

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

```
nix-review wip
...
[5 built, 0.0 MiB DL]
4 package were build:
python27Packages.azure-cli-core python27Packages.knack python37Packages.azure-cli-core python37Packages.knack
```


```
nix path-info -Sh ./result
/nix/store/z9jczg3mn1j8c8sqvn0mqsm232qg2633-python3.7-knack-0.6.2	 129.4M
nix path-info -Sh ./results/python37Packages.knack
/nix/store/93p7bxdh25zm8jddqi36l27l313i4i21-python3.7-knack-0.6.3	 129.5M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64886
base-commit: 4708662ebea8422156637c5bf50a46db34e69e4c
