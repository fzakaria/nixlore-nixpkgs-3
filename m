From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sourcehut.listssrht: add pygit2
Date: Sat, 30 Nov 2019 02:55:20 +0000
Message-ID: <74719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74719
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
while reviewing #74556, i noticed this failure
```
  File "/nix/store/dra8l6vjjjvfma90lj2whqkimr1n6r8b-python3.7-listssrht-0.38.3/bin/.listssrht-lmtp-wrapped", line 8, in <module>
    from listssrht.types.listaccess import ListAccess
  File "/nix/store/dra8l6vjjjvfma90lj2whqkimr1n6r8b-python3.7-listssrht-0.38.3/lib/python3.7/site-packages/listssrht/types/__init__.py", line 3, in <module>
    from listssrht.types.email import Email
  File "/nix/store/dra8l6vjjjvfma90lj2whqkimr1n6r8b-python3.7-listssrht-0.38.3/lib/python3.7/site-packages/listssrht/types/email.py", line 3, in <module>
    import pygit2
ModuleNotFoundError: No module named 'pygit2'
```
now it fails with actual runtime error because I don't know how to use it :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74719
base-commit: 2a8602e6ed95f53e29ecd072d62447e179b6e92c
