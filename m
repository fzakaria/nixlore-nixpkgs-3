From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Tue, 14 Apr 2020 22:01:06 +0000
Message-ID: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to enable VA-API without having to rebuild
Chromium.

Co-Authored-By: ElXreno <elxreno@gmail.com>
Co-Authored-By: misuzu <bakalolka@gmail.com>

###### Motivation for this change

Alternative implementation of #85076. Solves the VA-API part of #82443.

Advantages:
- Doesn't require `--ignore-gpu-blacklist`, i.e. VA-API can be configured independently of other GPU features
- Will explicitly break all existing VA-API setups (vs. silently). Bonus: We could add instructions via a `throw` statement.
- Doesn't interfere with `commandLineArgs`. I.e. we don't accidentally enable VA-API if that argument is set.

Disadvantages:
- More complex!

TODOs:
- [x] Add a `throw` statement for `useVaapi`?
- [x] Check the Ozone build (WIP). At least on M80 the build did fail (I wrote a possible fix, but for now it seems best to disable VA-API for Ozone).
- [x] Add some documentation
- [x] Verify the build on AArch64
- [x] Update the NixOS wiki after this PR (documentation)
  - https://nixos.wiki/wiki/Chromium#Enable_GPU_accelerated_video_decoding_.28VA-API.29
  - https://nixos.wiki/wiki/Accelerated_Video_Playback#Chromium

Tests:
- [x] On a working VA-API setup
- [x] Without any VA-API drivers
- [x] With XWayland (expected: VA-API doesn't work, depending on the driver)
  - `enableVaapi = false`: Works as expected
    - Only drawback: Additionally prints `vaInitialize failed: unknown libva error`
    - But: `chrome://gpu` now even shows the correct `Video Decode` information: `Unavailable` -> `Software only. Hardware acceleration disabled`
  - `enableVaapi = true`: Wrong VA information, but ok
    - The same as before, but `chrome://gpu` now incorrectly shows `Video Decode: Hardware accelerated` (despite the libva error and VA not actually working)
- [x] Optional: In a VM (`virtio`)
- [x] Invalid `LIBVA_DRIVER_NAME` value: Fallback to SW rendering (only wrong VA information shown, like in the second XWayland case)
- [x] VA-API on `radeon` almost works now (at least on my old HD 6950) \o/
  - Was broken before, probably fixed in the meantime by a Mesa update
  - Update: There are some minor visual glitches left at the bottom of the screen but it's watchable (vs. completely visually broken as before)
- Tested drivers: `i965`, `iHD`, and `r600` (some visual glitches with VA-API, but ok)

Note: We could also add `chromium-vaapi` but I'd like to avoid that for now (as we're still experimenting with it).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85253
base-commit: e5450d9d004141fa9052d72bbb5238e50922b39f
