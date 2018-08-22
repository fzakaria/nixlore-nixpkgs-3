From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] flightgear: 2017.3.1 -> 2018.2.2
Date: Wed, 22 Aug 2018 21:51:45 +0000
Message-ID: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating flightgear.

Building the old version of flightgear - 2017.3.1 - also needs the first commit, as https://github.com/NixOS/nixpkgs/commit/0624e4939d5491257d78b187c3009309c6cc793f breaks the build on master.

Sadly, while building fine, I get a segfault when running the fgfs binary on a 18.03 NixOS system when building on master. :/ When cherry picked to 18.03 it works though.

- [X]  Find out why it segfaults Edit: `glxinfo` segfaults as well... So it seems to be a more general problem
- [x]  Test patch against stable channel, maybe there is an issue with the master branch in general **EDIT:** Yep, works fine, when cherry-picking the three commits on channel/18.03. Has anyone an idea what's up with that?

Would supersede https://github.com/NixOS/nixpkgs/pull/38891

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45487
base-commit: a89492b0f067bd0171557a40ce771b6b477bdb90
