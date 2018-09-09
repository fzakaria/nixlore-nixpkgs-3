From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [18.03] firefox{,-bin} 61.0.2 -> 62.0, firefox-esr: 60.1.0esr -> 60.2.esr
Date: Sun, 09 Sep 2018 11:19:00 +0000
Message-ID: <46417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46417
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This backports @taku0's firefox 62 update PR #46157 to 18.03.

The many difference to the original branch is that. I did not end up upgrading to a compatible sqlite version (`0.23.0` IIRC) sine that introduced a bunch of failures (e.g. sqlalchemy started failing etc..). Instead the bundled sqlite version is being used. I did not want to introduce yet another mass-rebuild and a bunch of package bumps just because firefox gets bumped. 18.09 is already on it's way and this will hopefully be (one of) the last firefox upgrade we have on 18.03 :-)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46417
base-commit: 36005e5edf5ac8b59df69b42fccb45779358d4a3
