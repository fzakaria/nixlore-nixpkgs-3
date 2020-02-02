From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 02 Feb 2020 20:31:46 +0000
Message-ID: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of the discussion in https://github.com/NixOS/nixpkgs/pull/77452.

This removes browsers from the `firefoxPackages.*` attrset that have open security issues and/or are unmaintained.

Keeping logic to build these packages greatly increases complexity of the firefox derivation, which makes maintenance much harder than necessary. This keeps support for the current firefox release and the ESR variant.

### `firefoxPackages.firefox-esr-52`
There's a comment next to it explaining some reasons on why this might be needed (plugins never ported to WebExtensions API).
If sb. needs to access these, fetching that version of firefox from a old nixpkgs checkout, is probably a better solution than to keep all the complexity.

### `firefoxPackages.firefox-esr-60`
I don't really understand the reasons for that. It's not supporting WebExtensions anymore, and it's an old ESR release. Probably people are just fine taking the current ESR release.

### `firefoxPackages.icecat`
Icecat upstream seems to be maintained by a single person, the current version has some open security issues (for months now). If people care about privacy, it's probably a much saner choice to go with the Tor Browser or a recent Firefox with some privacy plugins enabled.

### `firefoxPackages.icecat-52`
I don't see any reason in keeping this. `firefoxPackages.firefox-esr-52`, while terribly out of date, was meant for offline use only, so why is there a more privacy-focused variant of that for these offline applications?

###### Motivation for this change
Increase maintainability of the firefox package.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @oxij

Note that I didn't yet built any of these, and I could have made some errors while merging all these conditionals. I'd appreciate everybody taking a very close look :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79115
base-commit: d2c86759b45bf26fe443e25cda921d32aba3fe66
