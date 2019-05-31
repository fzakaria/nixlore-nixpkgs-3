From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnat: init at 9
Date: Fri, 31 May 2019 15:05:38 +0000
Message-ID: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gnat is the Ada compiler frontend in gcc. It used to be in nixpkgs based on gcc 4.5 but it broke when the cc wrappers were rewritten. I've been trying to get it to work with gcc 9 and the current cc wrapper scripts. I think I've ported all relevant parts, but for now, it seems the configure script is not convinced it has a gnat compiler available. I'm having a hard time figuring out why.

Currently, this PR needs a rebuild of the world because it needs some additions in `cc-wrapper/add-flags.sh`. An alternative option is to give gnat its own add-flags variant.

I don't have the time to finish this right now, so help is appreciated.

#### TODO

- [ ] Fix build non-determinism, see #9212.
- [ ] See if the `add-flags.sh` change can be avoided so a world rebuild isn't necessary.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/62314
base-commit: 19de59a9bec006c712470f2bfa48bf420c0199b1
