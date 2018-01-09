From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ngx_pagespeed, psol: 1.11.33.4 -> 1.13.35.1
Date: Tue, 09 Jan 2018 17:07:24 +0000
Message-ID: <33658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33658
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build when used with nginxMainline.

(FWIW, 1.11.33.4 is from 2016-09-15)

###### Motivation for this change

Fix ngx_pagespeed when used with nginxMainline.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @3noch

I haven't tested this on an actual server yet, just ran into the build failure and thought I'd fix it.
Looks like enabling requires non-trivial (and possibly Nix-unfriendly) configuration, don't think I'll be using it in the near future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33658
base-commit: d6bf8eb71b4e9cbf0aa995449ceb55396e1f6d38
