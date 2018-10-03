From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Wed, 03 Oct 2018 17:53:13 +0000
Message-ID: <47788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47788
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(+ update blackmagic to latest commit which includes gcc7 fixes)

(cherry picked from commit b3531b9719f37de1c25c40192399b34dba4e0494)

###### Motivation for this change

We just updated gcc-arm-embedded in master to version 7. I think this is the change which should get into 18.09 release too, because otherwise we'll ship a rather old embedded compiler.

As discussed with @mic92 in https://github.com/NixOS/nixpkgs/pull/47542 I am sending a pull request to "release-18.09", where I kept `gcc-arm-embedded = gcc-arm-embedded-6;` as requested, so only a new `gcc-arm-embedded-7` package is added.

If you think we should point `gcc-arm-embedded` to version 7, I'll be happy to amend the commit and return the line `gcc-arm-embedded = gcc-arm-embedded-7;` back.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47788
base-commit: 536f6e86cf1b3fedf8bfc71e8ce3d7bf2fa2c497
