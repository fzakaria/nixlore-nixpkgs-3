From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sonata: fix runtime error
Date: Mon, 16 Dec 2019 15:24:03 +0000
Message-ID: <75762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75762
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently sonata fails to run with this error:
```
$ sonata 
/nix/store/b1f3r3g9lpmn591fpk40syrh4m80y971-sonata-1.7b1/lib/python3.7/site-packages/sonata/launcher.py:159: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk, Gdk
Traceback (most recent call last):
  File "/nix/store/b1f3r3g9lpmn591fpk40syrh4m80y971-sonata-1.7b1/bin/..sonata-wrapped-wrapped", line 9, in <module>
    sys.exit(run())
  File "/nix/store/b1f3r3g9lpmn591fpk40syrh4m80y971-sonata-1.7b1/lib/python3.7/site-packages/sonata/launcher.py", line 186, in run
    from sonata import main
  File "/nix/store/b1f3r3g9lpmn591fpk40syrh4m80y971-sonata-1.7b1/lib/python3.7/site-packages/sonata/main.py", line 38, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
Adding `setuptools` to propagatedBuildInputs fixes it

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

cc @rvl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75762
base-commit: 7591046012fcaa394b2d5886cc32f3740ea2e66e
