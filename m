From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel config: Enable MEDIA_CONTROLLER
Date: Mon, 20 Nov 2017 23:54:22 +0000
Message-ID: <31881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31881
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this disabled, cameras would not get a `/dev/mediaX` entry matching
the `/dev/videoX` which broke any application (e.g: `uvcdynctrl -l`,
`media-ctl -p`) depending on this interface.

Should also be applied to 17.09.

###### Motivation for this change

Broken utilities which work seamlessly on Ubuntu 16.04 but are unusable on Nixos (because of the missing config). Unable to properly setup a camera from "The Imaging Source".

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested configure seamlessly with all supported kernels:

~~~
  linuxPackages_beagleboard.kernel
  linuxPackages_hardened_copperhead.kernel
  linuxPackages_mptcp.kernel
  linuxPackages_rpi.kernel
  linuxPackages_4_4.kernel
  linuxPackages_4_9.kernel
  linuxPackages_4_13.kernel
  linuxPackages_4_14.kernel
~~~

Tested complete build with `linuxPackages_4_9.kernel`, booted with it and now successfully used `uvcdynctrl -l`, `media-ctl -p` and broken gstreamer pipelines with my camera. `/dev/media0` now show up when I plug my usb camera.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31881
base-commit: 882324e3a786ceba0bdee9b7d21e6543747aed68
