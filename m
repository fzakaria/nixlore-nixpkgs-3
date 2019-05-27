From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tk: add missing headers for Darwin
Date: Mon, 27 May 2019 17:16:12 +0000
Message-ID: <62125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62125
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds the missing headers to tk, which are used to build tix.
```console
In file included from ./generic/tixInputO.c:17:
In file included from private_headers/generic/tkInt.h:19:
private_headers/generic/tkPort.h:25:11: fatal error: 'tkMacOSXPort.h' file not found
#       include "tkMacOSXPort.h"
                ^~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:294: tixInputO.o] Error 1
builder for '/nix/store/4m3ibf7zdkx658rbd3082c1dn67sb4wc-tix-8.4.3.drv' failed with exit code 2
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62125
base-commit: 69796ba25de00a6699145a82c7ab42365d721a14
