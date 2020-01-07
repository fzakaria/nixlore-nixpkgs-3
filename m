From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/plan9port:
Date: Tue, 07 Jan 2020 13:20:01 +0000
Message-ID: <77228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add NixOS option to make Plan 9 from User Space globally available via the
PLAN9 environmental variable.

---

###### Motivation for this change

I've used Plan9port with NixOS for as long as I can remember, and I believe this is the best method of integration ([Acme](http://acme.cat-v.org/) is a great editor for Nix expressions). Obviously this is a trivial NixOS module, but I think that it is useful documentation and better than a note on the wiki.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @AndersonTorres @bbarker @ftrvxmtrx @kovirobi - plan9port maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77228
base-commit: bf012bcd31336d476020cac087c809d5a28d277c
