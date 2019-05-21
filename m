From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.mypy: 0.700 -> 0.701
Date: Tue, 21 May 2019 00:36:11 +0000
Message-ID: <61774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61774
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update package to latest

removed lxml as it isn't needed by the package according to the setup.py https://github.com/python/mypy/blob/master/setup.py#L181 and was moved to a test dependency.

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
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Closure size:
```
nix path-info -Sh /nix/store/9hcdyp60xyjsdqqsxghsn88kmf63w3j4-python3.5-mypy-0.700
/nix/store/9hcdyp60xyjsdqqsxghsn88kmf63w3j4-python3.5-mypy-0.700         111.4M
nix path-info -Sh /nix/store/4dcm8c8hfl3h0zmfnkl8xa47wwjdvzi9-python3.5-mypy-0.701
/nix/store/4dcm8c8hfl3h0zmfnkl8xa47wwjdvzi9-python3.5-mypy-0.701         104.5M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61774
base-commit: ff497b7b08085f5aa963c1d01e5339924967e1e0
