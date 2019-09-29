From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.shodan: 1.14.0 -> 1.17.0
Date: Sun, 29 Sep 2019 12:41:07 +0000
Message-ID: <70017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70017
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken when reviewing an update

closes #69915

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

before:
```
[nix-shell:~/.cache/nix-review/pr-69915]$ ./results/python37Packages.shodan/bin/shodan --help
Traceback (most recent call last):
  File "/nix/store/ml9d088ac6qp5z1wsg5n4i0vr3fm0my7-python3.7-shodan-1.17.0/bin/.shodan-wrapped", line 7, in <module>
    from shodan.__main__ import main
  File "/nix/store/ml9d088ac6qp5z1wsg5n4i0vr3fm0my7-python3.7-shodan-1.17.0/lib/python3.7/site-packages/shodan/__main__.py", line 32, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
after:
```
$ ./result/bin/shodan --help
Usage: shodan [OPTIONS] COMMAND [ARGS]...

Options:
  -h, --help  Show this message and exit.
...
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70017
2 package were build:
python27Packages.shodan python37Packages.shodan
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70017
base-commit: 2436175f6351b265398405ece62a2124d7c68440
