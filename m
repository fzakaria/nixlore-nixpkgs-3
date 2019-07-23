From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Tue, 23 Jul 2019 12:15:52 +0000
Message-ID: <65300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Emacs 27 has a few desirable changes, like early-init.el and a native json parser (50x speed up). Unfortunately, it won't be released for a few months minimum, probably a year. I need help testing emacs, as it is so big. I also haven't checked if there any new compile options, etc, etc. This is all pretty overwhelming, so if you spot anything please let me know.

I am also wondering how we should version the release, because at a guess we can't ask for `master` revision because the sha256 will fail. Right now my plan was to just periodically update the rev and sha, but there's *gotta be a better waaaaaaaaaaay*.

You can build it with `nix-build -A emacsHead`

Changelog: https://github.com/emacs-mirror/emacs/blob/master/etc/NEWS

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65300
base-commit: 2e6277f1794f56222aae164311005b7e372a38e0
