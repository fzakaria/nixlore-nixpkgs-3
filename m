From: "Phreyr" <Phreyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] screenFetch: 2016-01-13 -> 2016-10-11
Date: Sun, 16 Oct 2016 23:12:58 +0000
Message-ID: <19609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19609
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Keeping packages up-to-date, and with correct dependencies.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] macOS
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Added `ncurses` as it is needed when using the `-t` switch. Also switched to `fetchFromGitHub` as it seems like the preferred way of doing things.

The only thing I'm unsure about, is whether the package should be renamed `screenfetch-unstable` as per the naming convention. Please advise!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19609
base-commit: e3c3153dd0027fdc00e3c4692ff1fa286f8302e3
