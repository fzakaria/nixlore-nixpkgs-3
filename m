From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.09] sqlite: 3.25.3 -> 3.26.0
Date: Sat, 15 Dec 2018 01:23:39 +0000
Message-ID: <52141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52141
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://blade.tencent.com/magellan/index_en.html

The page suggests claims that sqlite <3.26.0 is vulnerable to "Remote code execution, leaking program memory or causing program crashes".

This PR backports the commit made by @dtzWill on master (PR #51352).

I am still a bit confused by the fact that google upgraded to 3.25.0 to fix the issue https://chromium.googlesource.com/chromium/src/+/c368e30ae55600a1c3c9cb1710a54f9c55de786e. If that is indeed sufficient we do not need merge this straight into the release branch but can let all the rebuilds take place on staging instead.

###### Things done

I rebuild `python3Packages.sqlalchemy` successfully. It comes with a larger test suite that seems like a good "smoketest".

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52141
base-commit: 7e88992a8c7b2de0bcb89182d8686b27bd93e46a
