From: "rdnetto" <rdnetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Improve cross referencing in NixOS Manual
Date: Thu, 12 Apr 2018 08:55:25 +0000
Message-ID: <38831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38831
X-GitHub-Login: rdnetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Discoverability of Appendix A, which documents the options, is poor. This results in issues like #20548, where users copy isolated snippets without understanding them.

###### Things done
This PR modifies all references to options in manual to be links or cross-references to their section in the appendix. This means that the generated HTML will render them as hyperlinks, and that the manual will fail to build if someone removes/renames an option without updating it.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38831
base-commit: 24827a58fbca47aba7c73f9164365bcbc7b8ffdb
