From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Tue, 01 Jan 2019 13:37:36 +0000
Message-ID: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From:

  ftp://ftp.gnu.org/gnu/aspell/dict/0index.html

Also sets the default homepage of the dictionaries to
the above URL.

The Marathi and Hindi dictionaries both contain `u-deva.{cmap,cset}` files, which cause a conflict. This patch adds those files from the Marathi dictionary into the main aspell package like [Debian does](https://sources.debian.org/src/aspell/0.60.7%7E20110707-5/debian/patches/02_u-deva_common_data.diff).

###### Motivation for this change

I intended to add the Finnish dictionary to `aspellDicts` but noticed there’s a fairly large bunch of official ones not included so why not add them all in one go?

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53143
base-commit: e6d8d29f30676d0b0762fbfedbeac1e256ef9477
