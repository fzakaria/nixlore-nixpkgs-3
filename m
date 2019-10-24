From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildLazyBinaries: init build support helper
Date: Thu, 24 Oct 2019 21:48:33 +0000
Message-ID: <71951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71951
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps create shell binaries, which build their corresponding
packages, only when run.

By default, it uses package names identical to command
names. Binaries, contained by packages with different name, can be
listed in a catalog.

###### Motivation for this change

I often want to update my system, but I also want to have access to many packages on my system path. This creates a tension: installing many packages means lots of download volume and / or build time (especially if you're on master).

Considering the pervasive laziness of nix, wouldn't it be nice, if there was a sort of lazy nix-shell, that would build packages only at the last second, before calling into binaries from them?

###### Things done

This is a proof of concept, mainly for personal use and to gauge interest.
It might already be a workable prototype, please have a look at the code comments, to get a sense of the direction, I can see this going.

I'm open to suggestions for the interface, especially on collision-detection/prioritization/runtime-dispatch and renames.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

not sure who to cc this to, in particular. I need feedback about having the catalog built on hydra and other integrations. I think, right now, this should already be of interest to everybody doing nixos development, but a nixos module for it could also benefit infrequent users of heavy packages, replacing `nix-shell -p`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71951
base-commit: 6455c0d03b0b6cd91f5b2df1045ae6618e90ef07
