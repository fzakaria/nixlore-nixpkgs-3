From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.ftfy: Fix dependencies
Date: Tue, 07 Apr 2020 00:50:44 +0000
Message-ID: <84528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84528
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Without `setuptools` the package doesn't work.
```
$ nix run nixpkgs.python3Packages.ftfy -c ftfy
Traceback (most recent call last):
  File "/nix/store/mvikxjsy91xi29grfkmanvf8il4x9wl5-python3.7-ftfy-5.7/bin/.ftfy-wrapped", line 6, in <module>
    from ftfy.cli import main
  File "/nix/store/mvikxjsy91xi29grfkmanvf8il4x9wl5-python3.7-ftfy-5.7/lib/python3.7/site-packages/ftfy/__init__.py", line 11, in <module>
    from ftfy import fixes
  File "/nix/store/mvikxjsy91xi29grfkmanvf8il4x9wl5-python3.7-ftfy-5.7/lib/python3.7/site-packages/ftfy/fixes.py", line 11, in <module>
    from ftfy.badness import text_cost
  File "/nix/store/mvikxjsy91xi29grfkmanvf8il4x9wl5-python3.7-ftfy-5.7/lib/python3.7/site-packages/ftfy/badness.py", line 9, in <module>
    from ftfy.chardata import chars_to_classes
  File "/nix/store/mvikxjsy91xi29grfkmanvf8il4x9wl5-python3.7-ftfy-5.7/lib/python3.7/site-packages/ftfy/chardata.py", line 12, in <module>
    from pkg_resources import resource_string
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84528
base-commit: 36fbfe285d99d31f724dd360f622dc5c9058b065
