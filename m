From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raspberrypiWirelessFirmware: init
Date: Thu, 31 May 2018 19:47:40 +0000
Message-ID: <41327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41327
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The builtin wifi and bluetooth radios do not currently work in NixOS on the RaspberryPi 3 and Raspberry Pi Zero W, because some firmware files are missing.

###### Things done

This PR adds a package containing the missing wifi and bluetooth firmware and adds it to `enableRedistributableFirmware`. Some of the firmware files also exist in `firmwareLinuxNonfree`, but this package contains newer versions. Therefore, it must be placed later it the list to overwrite the files from `firmwareLinuxNonfree`.

I have not actually tested bluetooth, but wifi now works out of the box with this PR.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41327
base-commit: 680957d8b27de04d04a6502ef06f1a7ac7a930c4
