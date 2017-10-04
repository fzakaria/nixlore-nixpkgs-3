From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dovecot: 2.2.27 -> 2.2.32, dovecot_pigeonhole: 0.4.10 -> 0.4.20
Date: Wed, 04 Oct 2017 11:16:33 +0000
Message-ID: <30078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30078
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

dovecot-pigeonhole-0.4.10 is currently broken (which affects the 17.09 release as well)
It seems this is due to changes in dovecot and pigeonhole-0.4.10 does not work together anymore with dovecot-2.2.27.
(It crashes during the sieve "execute" command, the [change log](https://raw.githubusercontent.com/dovecot/pigeonhole/0.4.20/NEWS) mentions
"Part of the Sieve extprograms implementation was moved to Dovecot" in dovecot-2.2.26)

This change updates dovecot + dovecot-pigeonhole to their latest releases,
and fixes the above crash issue.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of the `dovecot-lda` binary
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30078
base-commit: 2b70f5e251e39a4dfb7150362dcb12f08e0ee6b3
