From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hydra: Temporarily unbreak hydra with the deprecated lib.closePropagation
Date: Sun, 15 Dec 2019 12:13:44 +0000
Message-ID: <75689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75689
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hydra fails to start on recent recent nixpkgs due to a change in Perl packaging: this has been reported [in #72783](https://github.com/NixOS/nixpkgs/issues/72783). @conferno in that thread suggested using `lib.closePropagation` as a fix, which is apparently deprecated, but works for now. I don't know enough about Perl or how Perl is packaged in NixOS to do a proper fix but this will at least unbreak hydra until then. I've tested this fix and it does indeed work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75689
base-commit: 83c5184398d57181ffe722876f4c807e098a0b49
