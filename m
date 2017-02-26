From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musescore: add darwin-specific package
Date: Sun, 26 Feb 2017 09:06:07 +0000
Message-ID: <23204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23204
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The [existing package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/musescore/default.nix) has: `platforms = platforms.linux` and I wanted a version that works on macOS. The added `musescore-darwin` package is basically a clone of the [Homebrew cask version](https://github.com/caskroom/homebrew-cask/blob/master/Casks/musescore.rb) and uses [the `.dmg` distributed by MuseScore](https://musescore.org/en/download).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23204
base-commit: 52507b3a9b2f9055594886250994a73871061ca0
