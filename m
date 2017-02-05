From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config.pl, all-hardware.nix: Add support for Hyper-V
Date: Sun, 05 Feb 2017 03:04:55 +0000
Message-ID: <22455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22455
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To Install to Hyper-V virtual machine using the minimal installation CD.

Hyper-V generation 2 VM requires the `hv_storvsc` module to boot. So this PR adds the module to the installation CD and `hardware-configuration.nix`.

The `modesetting` X11 video driver does not seem to work for Hyper-V, so this PR adds the `fbdev` video driver to `hardware-configuration.nix`.

Fixes #13971 and #9899.

Confirmed that I can boot from the minimal installation CD, install NixOS with X11, and start X11 in the installed NixOS. 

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22455
base-commit: 39339bd41c248522ec9e914c96d2ee291bdf5d57
