From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] redshift: allow using geoclue2 as the location provider
Date: Sat, 21 Oct 2017 05:30:19 +0000
Message-ID: <30634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30634
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This means it will pick up your location automatically, rather than requiring you to manually enter latitude and longitude. Useful if you're travelling or just lazy.

Two questions:
- Should the provider option be an enum? Currently there are only two options given by redshift, but accepting any string is a bit more "forwards-compatible" at the cost of discoverability.
- I think "geoclue2" should really be the default provider - that will provide good behaviour for most people out of the box. But that would break existing configs which set latitude and longitude (that would conflict with the new default provider). Thoughts?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30634
base-commit: b3b9ff4ba5e9e12f4111e1e37d9c0454f0388483
