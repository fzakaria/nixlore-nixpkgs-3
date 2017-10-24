From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] skktools: init at 1.3.3
Date: Tue, 24 Oct 2017 20:18:51 +0000
Message-ID: <30778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30778
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`skktools` is a collection of tools to manipulate (merge, sort etc.)
dictionaries formatted for SKK Japanese input method.

The main motivation for having `skktools` in nixpkgs comes from the desire to have
`fcitx-skk` in `fcitx-engines`, which depends on `libskk`
(https://github.com/ueno/libskk), which in turn has a (mild build time) dependency on a
tool like `skktools` for preparation of a default dictionary.
(Technically, `libskk` can be built without `skktools`, but is virtually useless without
a preprocessor for publicly available dictionaries.)

Further pull requests are planned for `libskk` and `fcitx-skk` (a `fcitx` engine) as
well as some standard dictionaries that can be used by `libskk` and/or `fcitx-skk`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30778
base-commit: ff63d3811fd74abd35d01b2a69570260830f6941
