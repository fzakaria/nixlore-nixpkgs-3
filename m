From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: fix wrapper to make proper symlink to icon
Date: Fri, 06 Apr 2018 16:07:00 +0000
Message-ID: <38515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38515
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The symbolic link `/nix/store/...-firefox-bin-59.0.2/share/icons/hicolor/128x128/apps/firefox.png` points to `/nix/store/...-firefox-release-bin-unwrapped-59.0.2/lib/firefox/browser/chrome/icons/default/default128.png`, but it should be `/nix/store/...-firefox-release-bin-unwrapped-59.0.2/lib/firefox-bin-59.0.2/browser/chrome/icons/default/default128.png`.

Because of this, `nix-env -i firefox-bin` results in error with 18.03.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38515
base-commit: 0af5b254ab6b3a54037ebab6fa09a85f52568d7f
