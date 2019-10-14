From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] ocrmypdf: 8.2.3 -> 9.0.3
Date: Mon, 14 Oct 2019 21:51:31 +0000
Message-ID: <71149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71149
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes ocrmypdf in nixpkgs 19.09, which currently shows:
```
# ocrmypdf --help
Traceback (most recent call last):
  File "/nix/store/b0lv6kp74xs12bh05jprlw6q4p37hsg7-ocrmypdf-8.2.3/bin/.ocrmypdf-wrapped", line 7, in <module>
    from ocrmypdf.__main__ import run_pipeline
  File "/nix/store/b0lv6kp74xs12bh05jprlw6q4p37hsg7-ocrmypdf-8.2.3/lib/python3.7/site-packages/ocrmypdf/__init__.py", line 18, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Kiwi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71149
base-commit: 92853bda19365022bf33893ced7b0e6796462959
