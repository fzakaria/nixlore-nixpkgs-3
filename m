From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnome3: use ibus from i18n.inputMethod
Date: Thu, 11 Jan 2018 02:13:12 +0000
Message-ID: <33731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33731
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since 3.6, GNOME 3 uses `ibus` by default: https://help.gnome.org/misc/release-notes/3.6/i18n-ibus.html.en

Before this change, vanilla `ibus` would end up in `environment.systemPackages` and clobber `ibus-with-plugins` as defined by `i18n.inputMethod.ibus.engines`.

Ref: https://github.com/NixOS/nixpkgs/pull/17532#issuecomment-237956139

I'm using these on top of unstable right now and it makes Anthy work at least.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33731
base-commit: cbef2f6fbf50d03f5f7e599f1144e46a825ae10a
