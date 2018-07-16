From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] release-18.03: Update VLC to version 3.0.3
Date: Mon, 16 Jul 2018 20:44:21 +0000
Message-ID: <43642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43642
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update VLC (and phonon-backend-vlc) to include fixes to security vulnerabilities.

See https://github.com/NixOS/nixpkgs/issues/43307

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

All executables run, with except of `tribler` that fails with 2 Python `ImportError`s (`sip` and `_tkinter`), however, the same errors happen when running `tribler` from the stable channel.

Built packages:
- vlc
- vlc_npapi
- libsForQt5.vlc
- tribler
- obs-studio
- megaglest
- libsForQt5.phonon-backend-vlc
- cantata

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43642
base-commit: b3dd272f090608b988bb0a9ad99c5b66bb19558c
