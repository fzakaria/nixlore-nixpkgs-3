From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Sun, 16 Jun 2019 11:12:50 +0000
Message-ID: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a common pitfall for NixOS users to declare some additional nix
search paths by setting `nix.nixPath` not noticing that they are
removing the default search paths.

This change introduces the option `nix.extraNixPath` which can be used
to add paths to the list of search paths without overriding the
defaults. Users most likely want to use this since it is less likely
they'll have to resort fiddling the `NIX_PATH` environment variable
themselves in order to repair their system.

/cc @lheckemann @flokli since we just helped a NixOS users at ZuriHack with recovering from such a situation.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/63201)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63201
base-commit: 636f1f08b0a1d26b6530a45a0b33ed1c3a081c02
