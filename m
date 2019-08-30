From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.dotnetcore2: init at 2.1.8.1
Date: Fri, 30 Aug 2019 19:43:19 +0000
Message-ID: <67787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67787
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Upstreaming this from an expression I use at work

why someone felt like packaging this instead of telling users to install it... idk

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

cc

includes dotnet-sdk closure, i will try to reduce the size of that package
```
$ nix path-info -Sh ./result
/nix/store/jxld4i96bfdk76ic904vkvczr50jpq2d-python3.7-dotnetcore2-2.1.8.1        834.4M
```
```
$ tree ./result/
./result/
├── lib
│   └── python3.7
│       └── site-packages
│           ├── dotnetcore2
│           │   ├── __init__.py
│           │   └── runtime.py
│           └── dotnetcore2-2.1.8.1.dist-info
│               ├── LICENSE.txt
│               ├── METADATA
│               ├── RECORD
│               ├── top_level.txt
│               └── WHEEL
└── nix-support
    └── propagated-build-inputs
```
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67787
1 package were build:
python37Packages.dotnetcore2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67787
base-commit: a7bf8161fa834a602278c15fcbdd955656b3aed8
