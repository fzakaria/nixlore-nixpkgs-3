From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Fri, 23 Mar 2018 22:25:43 +0000
Message-ID: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches largely from OE which just updated to 237,
few needed rebasing but nothing major.

NixOS uses systemd, and until now using musl
meant many things were not possible.

There are some org issues (I think?) to tackle
before it's possible to instantiate an NixOS config
using a custom localSystem parameter (aka using musl)
so I've yet to really test this in "action"
yet (container, VM).

Even so, this is a giant step for musl support!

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

I was unsure how to best apply all of the patches-- you can see
previous approaches in commit history for things like:

* Last time (pre-237): https://github.com/dtzWill/nixpkgs/commit/143796ff08ac47cce2e80e9defec65816c0b2093
* Earlier today: https://github.com/dtzWill/nixpkgs/releases/tag/systemd-musl-237-1

To keep this less crazy-looking I've instead combined the patches
(well, github combines them for us) which we fetch and apply as a single
"musl support patch".

Note that patch is actually against v238-stable, not our fork,
to keep it orthogonal to our NixOS changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37715
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
