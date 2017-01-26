From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mwprocapture: init at 1.2.3269
Date: Thu, 26 Jan 2017 04:47:42 +0000
Message-ID: <22160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22160
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking for feedback as this is my first NixOS kernel module package.

a driver for the Magewell Pro Capture family of pci-e cards.
Also includes the mwcap-info and mwcap-control utilities, for
changing pixel format settings on the card, among other things.
Uses v4l2 for video output, alsa/pulse for audio output

System configuration option to enable package:
  hardware.mwProCapture.enable = true;

###### Motivation for this change
This allows anyone who owns a pci-e Magewell capture device to capture video or stream and may provide a good base for future capture card related packaging (which is admittedly niche)

###### Things done
Substituted all hardcoded paths with paths pointing to the correct nixpkgs store output
Executables are patchelf'd and all dependencies are satisfied.
Module has been tested with the 4.9 kernel series and works well

###### Things to possibly be done
Package the quickstart guide and the users manual somewhere as documentation? Currently nothing is done with these

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22160
base-commit: 4276844cb0c6f1516f958bfe7096bd0d908d649e
