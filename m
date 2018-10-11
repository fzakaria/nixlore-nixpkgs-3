From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nftables: check ruleset syntax during build
Date: Thu, 11 Oct 2018 09:14:55 +0000
Message-ID: <48201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48201
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The nftables ruleset syntax should be verified during build to avoid misconfiguration.

~If the file is not syntactically valid, currently, the ruleset would be flushed without the new (incorrect) rules being applied, leaving the firewall in its default configuration (accept everything).~
Apparently, `nft` has become clever enough to not overwrite the old ruleset in case of a syntax error. However, the system configuration is still built and applied.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There are now two files with similar names: `nftables-rules-checked` and `nftables-check`. In my opinion, the `nftables-check` file (which is actually the service start script) has a pretty bad name. This could be changed to something more meaningful to avoid confusion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48201
base-commit: 3dec3de2d3a89ea212154aaaca4621fb62a16af6
