From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blivet: add missing selinux module
Date: Sun, 12 Jan 2020 18:43:42 +0000
Message-ID: <77572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77572
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the hetzner-bootstrap fails with this error
```
xenon> Traceback (most recent call last):
xenon>   File "/nix/store/0b6bjv4scdn557pac7bmqm6qfhc7smbr-nixpart-0.4.1/bin/.nixpart-wrapped", line 10, in <module>
xenon>     from nixkickstart import NixKickstart
xenon>   File "/nix/store/0b6bjv4scdn557pac7bmqm6qfhc7smbr-nixpart-0.4.1/lib/python2.7/site-packages/nixkickstart.py", line 24, in <module>
xenon>     from blivet.deviceaction import *
xenon>   File "/nix/store/qdd6x15bqjb2ci050djp8a0p3rh8znaf-blivet-0.17-1/lib/python2.7/site-packages/blivet/__init__.py", line 68, in <module>
xenon>     from devices import *
xenon>   File "/nix/store/qdd6x15bqjb2ci050djp8a0p3rh8znaf-blivet-0.17-1/lib/python2.7/site-packages/blivet/devices.py", line 103, in <module>
xenon>     from devicelibs import mdraid
xenon>   File "/nix/store/qdd6x15bqjb2ci050djp8a0p3rh8znaf-blivet-0.17-1/lib/python2.7/site-packages/blivet/devicelibs/mdraid.py", line 25, in <module>
xenon>     from .. import util
xenon>   File "/nix/store/qdd6x15bqjb2ci050djp8a0p3rh8znaf-blivet-0.17-1/lib/python2.7/site-packages/blivet/util.py", line 3, in <module>
xenon>     import selinux
xenon> ImportError: No module named selinux
```
This should fix it

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77572
base-commit: 61cf52bc17ddec7d2c0a5ae18d74adac6c4b25d2
