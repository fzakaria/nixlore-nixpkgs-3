From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] freetype: 2.10.0 -> 2.10.1
Date: Tue, 09 Jul 2019 12:25:04 +0000
Message-ID: <64513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64513
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://sourceforge.net/projects/freetype/files/freetype2/2.10.1/

I've been experimenting with mini bootstrap to get freetype and harfbuzz
built with support for the other, as well as using freetype's default
(instead of "encumbered" cleartype) mostly to see what the state of
things were and for potentially avoiding any/all color fringing
without mucking with lcd filter settings.

This PR simply bumps the freetype version, don't worry :).
Not sure the bootstrap dance helps anything, but if anyone has
**recent** images/data/information on default ("Harmony"?) vs
"encumbered" cleartype that'd be appreciated.

I've been happy with Harmony so far, but maybe I'm not looking at the
right details or use different sorts of programs...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64513
base-commit: 46d91410afc74d2c5ddf08921a6befb3da18784a
