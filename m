From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Terraria server service
Date: Sun, 10 Jul 2016 04:56:08 +0000
Message-ID: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bring the existing Terraria package to NixOS. Uses tmux to run it since the terraria server runs as an interactive prompt; it should be possible to set up a socket so that the prompt can be accessed again to administrate the server, but I wasn't able to get that to work. In the meantime this is a good first step.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x (none)] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Notes

I had to add a chmod +x to get the terraria package to run on my NixOS box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16832
base-commit: 381967327ff7e9885a6ebd32b13580a8a95ee5fc
