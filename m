From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zbar: 0.10 -> 0.22 (new upstream)
Date: Mon, 25 Mar 2019 09:26:59 +0000
Message-ID: <58247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58247
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The original upstream at http://zbar.sourceforge.net/ has not produced a
new release or a new commit on their repository in about 7 years. Most
distros (Debian, Gentoo, Arch, ...) have switched already to the more
maintained fork at https://github.com/mchehab/zbar

Update dependencies from qt4 to qt5, reducing "electrum" closure size in
the process (now only depends on one Qt version).
```
$ nix path-info -Sh /nix/store/1vr26j7z8bdg4d5diln6gzpdrfgaxf26-electrum-3.3.4  # old
/nix/store/1vr26j7z8bdg4d5diln6gzpdrfgaxf26-electrum-3.3.4         1.4G
$ nix path-info -Sh /nix/store/mngfcgfhak1lg3zflw45b6fxkc3l7pzy-electrum-3.3.4  # new
/nix/store/mngfcgfhak1lg3zflw45b6fxkc3l7pzy-electrum-3.3.4         1.2G
```
Tested with zbarcam-gtk, zbarcam-qt, and electrum's QR code features (generation & scanning).

FYI @7c6f434c current zbar maintainer (added myself to the list at the same time)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58247
base-commit: 7c9e225d89c4653119708fcf6565de1d40035489
