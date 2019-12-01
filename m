From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buku: fix bukuserver (missing module)
Date: Sun, 01 Dec 2019 12:30:16 +0000
Message-ID: <74781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74781
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`bukuserver` crashes on startup:

<samp>No module named 'flask_admin'</samp>
```
Traceback (most recent call last):
  File "/nix/store/5qi5nyzyj794d90jk4i91xbwnzc8p3qb-buku-4.2.2/bin/.bukuserver-wrapped", line 6, in <module>
    from bukuserver.server import cli
  File "/nix/store/5qi5nyzyj794d90jk4i91xbwnzc8p3qb-buku-4.2.2/lib/python3.7/site-packages/bukuserver/server.py", line 10, in <module>
    from flask_admin import Admin
ModuleNotFoundError: No module named 'flask_admin'
```
I just had to add the `flask-admin` package to the wrapper's PATH.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ~~Ensured that relevant documentation is up to date~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @matthiasbeyer @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74781
base-commit: c4dc27cfaf4a09415ed732d82dd51895b49ab09e
