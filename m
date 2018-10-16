From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plex: use buildFHSUserEnv; update to 1.13.9.5439
Date: Tue, 16 Oct 2018 04:02:02 +0000
Message-ID: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE**: Credit for this work and change all goes to @yegortimoshenko who actually did this module rewrite. I've just rebased it.

###### Motivation for this change

The original motivation is that Plex now downloads plugins at runtime and expects to be able to randomly execute such binaries.

* Replaces #38767  plex: use buildFHSUserEnv #38767
* is rebased (albeit rebased and tested on `channels/nixos-unstable`)
* is tested with and without the module rewrite (note, I didn't test any sort of downgrade scenarios, only w/ and w/o the `buildFHSUserEnv` rewrite. according to discussion on #48505, this is sufficient)
* is updated with the latest (non-PlexPass) version of Plex

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48506
base-commit: aefd5cf8e651ca5720db72a78150753121967460
