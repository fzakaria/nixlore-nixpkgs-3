From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] manual/options-to-docbook: remove string escaping
Date: Wed, 31 Jan 2018 19:55:51 +0000
Message-ID: <34469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34469
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes escaping of strings which lead to a false presentation in the
resulting manpages (e.g. "${someExpression}" in an option's default
value resulted in "\\${someExpression}" in the manpages) which cannot be copied as is
and thus might be misleading in a manual.

Multiline-strings are now identified by the contained newlines and escaping them
is not necessary as they already have to be escaped in the module's definition.

-> [example of escaped default value](https://nixos.org/nixos/manual/options.html#opt-services.mpd.musicDirectory)
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/34469
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
