From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ddclient: Fix #49258
Date: Sat, 27 Oct 2018 21:51:25 +0000
Message-ID: <49312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49312
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

from 18.03 to 18.09 the option `services.ddclient.domain` was changed to `services.ddclient.domains`
and `services.ddclient.domain` became a rename for the `services.ddclient.domains option`.
Sadly that was also a type change from `str` to `listOf str` and so, one can't keep the configuration
from 18.03 and has to change it, which makes for a rough transition from 18.03 to 18.09.

Otherwise introducing the change would break the configuration for those people,
who changed the type of the value but kept the name `domain` for the configuration
option.

People, which also changed the name of the option from `domain` to `domains`
will not be affected by the fix and so I think the fix is still a good idea, as most likely
people will also change the name of the option.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] built my nixos system with this and checked the resulting file `/etc/ddclient.conf`.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49312
base-commit: 4c8a198f12ed3131615e725c59349b04b8ed18a3
