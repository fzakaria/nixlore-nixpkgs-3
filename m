From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dropbox: 16.4.29 -> 16.4.30
Date: Sun, 01 Jan 2017 14:29:58 +0000
Message-ID: <21564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21564
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

dropbox: 16.4.29 -> 16.4.30

Apologies in advance if this is seen as politicizing something which shouldn't be (or if this is not the right platform for doing so) - I will naturally edit the text here if it is not in line with what the project wants, but otherwise I'll simply copy paste in this text every time I do a new PR for dropbox.

---

Dropbox on NixOS is a royal pain in the rear due to:

1. Forced upgrades where anything but the latest version will simply stop working
2. No changelog when new versions are released

This user hostile approach by Dropbox means that dropbox stops working on NixOS from the time a new version is released and until the nixpkgs repository is updated.

Please consider using one (or more) of these free and open source alternatives:

 - [Librevault](https://librevault.com)
 - [Nextcloud](https://nextcloud.org)
 - [ownCloud](https://owncloud.org)
 - [Syncthing](https://syncthing.net)

Note: This is not in any way an endorsement of any of the projects mentioned above.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Cc: @ttuegel @aristidb @domenkozar @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21564
base-commit: c58b4cf69394c406b963c9b141b45886d68e9593
