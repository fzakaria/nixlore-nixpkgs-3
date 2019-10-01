From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transifex-client: Add missing setuptools dependency
Date: Tue, 01 Oct 2019 12:36:06 +0000
Message-ID: <70170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70170
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix runtime error:
```
Traceback (most recent call last):
  File "/nix/store/q9nlwh7ndxp7p6ivx1ac7k6w8vkhfgc4-transifex-client-0.13.6/bin/.tx-wrapped", line 7, in <module>
    from txclib.cmdline import main
  File "/nix/store/q9nlwh7ndxp7p6ivx1ac7k6w8vkhfgc4-transifex-client-0.13.6/lib/python3.7/site-packages/txclib/cmdline.py", line 7, in <module>
    from txclib import utils
  File "/nix/store/q9nlwh7ndxp7p6ivx1ac7k6w8vkhfgc4-transifex-client-0.13.6/lib/python3.7/site-packages/txclib/utils.py", line 37, in <module>
    from txclib.web import user_agent_identifier, certs_file
  File "/nix/store/q9nlwh7ndxp7p6ivx1ac7k6w8vkhfgc4-transifex-client-0.13.6/lib/python3.7/site-packages/txclib/web.py", line 5, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
```
This is an issue in 19.09 as well and needs to be backported.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70170
base-commit: f7765fb052879f109c4920e13569173934c1b57d
