From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Sat, 17 Sep 2016 11:03:00 +0000
Message-ID: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes `/run/setuid-wrapper-dirs` a separate tmpfs with `nosuid` bit unset; this makes it possible to return `nosuid` to `/run`. To ensure smooth transition, this adds more logic to activation script to check if a special filesystem already exists, and mount it rather than remount if it's not.

Tested by checking that after switch from old configuration (with `/run/setuid-wrapper-dirs` already existing, which is a more difficult case to handle) `sudo` works, and that after a clean reboot it works too.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18689
base-commit: 32560d26998fb593d512ac8dce0946486bb299f1
