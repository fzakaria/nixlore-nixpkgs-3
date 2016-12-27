From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gphoto2: nixos programs module to configure udev
Date: Tue, 27 Dec 2016 19:02:30 +0000
Message-ID: <21444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21444
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #21420.

###### Motivation for this change

See #21420: I plugged in my digital camera and could not run `gphoto2` to download images as regular user due to insufficient permissions. This adds a NixOS option `programs.gphoto2.enable` that installs not just `gphoto2`, but also a file of udev rules for setting the group ownership of a plugged-in camera to `camera`.

Tested on my NixOS 16.09.git.9db36f2 and then applied changes to master.

First contribution, happy to learn and fix anything to follow standards better.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] (N/A) macOS
   - [X] Linux
- [ ] (N/A) Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] (N/A) Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21444
base-commit: c311871a6d0a3f83a0cec3e6b8804a741b83dcb5
