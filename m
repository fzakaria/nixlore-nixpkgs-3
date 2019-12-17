From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Tue, 17 Dec 2019 22:33:48 +0000
Message-ID: <75840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [uberwriter](https://github.com/UberWriter/uberwriter), a simple, but feature-rich markdown editor.

###### Changes

First I updated `pypandoc` to an unstable version to make it work with pandoc v2. I based my change on PR #56592. There's also news on the `pypandoc` situation: It seems like the maintainer of `uberwriter` will [maintain `pypandoc` in the future](https://github.com/UberWriter/uberwriter/issues/184#issuecomment-565523550).

Then I added a package for `uberwriter`'s current master revision. I chose to use an unstable version because `uberwriter` recently switched build system. I had already previously tried to get `uberwriter` to work, but I couldn't manage to make Nix and its custom build system to get along. Now they use `meson` and `ninja` which works pretty well together with `wrapGAppsHook`. As they'll probably stick with this for the next major release 2.2.0, it's probably not worth it to invest any more time into the old build system. Sadly the last beta release also includes this old build system.

I also delete two packages that are distributed with UberWriter: `pylocales` and `pressagio`. These could probably be distributed by Nix, but would require light patching of UberWriter. However this is currently not necessary as `pylocale` is never imported and `pressagio` is only used in an internal module for auto correct that is in turn never imported, as this feature is not used currently.

###### Things done

Tested the following features of UberWriter that I am aware of:

* Editing, Different Editor modes
* Preview
* Inline Preview (for footnotes, LaTeX formulas, images ...)
* Inline Dictonary Integration
* Dark Mode
* Export (pdf and xml)
* Tutorial

What I haven't thoroughly tested so far is Spell Checking with Gspell, as I don't have a proper Gspell dictionary set up on my system. Gspell behaves in Gedit same as in UberWriter, so it seems fine.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75840
base-commit: dae537c37adcc3bece8d3dba599fd842f74b6df6
