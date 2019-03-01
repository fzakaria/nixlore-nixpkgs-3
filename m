From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Fri, 01 Mar 2019 06:16:15 +0000
Message-ID: <56565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR attempts to rewrite the Plex derivation and NixOS module to use `buildFHSUserEnv`. Plex downloads binary codecs from the internet and runs them, and this prevents errors when that happens. This PR is an alternative to #48506 that maintains compatibility with the previous Plex `dataDir` option.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Remaining questions
- We now default to a `dataDir` in `$HOME` if none is given to the FHS userenv, since that feels less likely to break without running as elevated permisisons (though the NixOS module keeps the previous default). Does this make sense?
- Is there a nicer way to do the `plex` / `plexRaw` split that still allows overriding `plexRaw.src` for Plex Pass users?
- Does this sound sensible?

cc @yegortimoshenko @colemickens @dywedir @Forkk @LnL7 @pjones @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56565
base-commit: 8f33fb51835324878eb914aa740618b18bc804bc
