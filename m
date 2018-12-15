From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add bluez full package
Date: Sat, 15 Dec 2018 06:04:10 +0000
Message-ID: <52168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52168
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds the top-level `bluezFull` package.  This `bluezFull` package enables all the plugins provided by the `bluez` package.

It would be nice to have this `bluezFull` package for people that want to just get a `bluez` with all the bells and whistles instead of having to enable them one-by-one and compile `bluez` themselves.

I think this will mainly be used by people who want to use the Wiimote and Playstation 3/4 controllers over bluetooth without having to enable the individual options on `bluez`.

I called this package `bluezFull` after the `gitFull` package, but I am open to suggestions as to what it should be called.  Another candidate might be `bluezWithPlugins`.

Pinging @veprbl (because of #51895).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52168
base-commit: ac22b8db0945d977d5b37f64acbcbaabee333383
