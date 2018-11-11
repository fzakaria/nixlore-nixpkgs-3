From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] ffmpeg: misc cleanups
Date: Sun, 11 Nov 2018 03:03:33 +0000
Message-ID: <50220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50220
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are 5 versions of ffmpeg included in nixpkgs, 2 of which are not supported upstream as I understand it. This attempts to switch packages to a more up to date version where possible. As a result `ffmpeg_1` can be dropped; `ffmpeg_0` still remains :/ with a single reverse dependency `gst-ffmpeg`. The packages depending on `gst-ffmpeg` are:

- [x] `miro` - depends on other deps marked as insecure already - `webkitgtk24x-gtk2` - so perhaps could be dropped? - https://github.com/NixOS/nixpkgs/pull/50354
- [x] `gnash` - as per https://github.com/NixOS/nixpkgs/pull/26620 gstreamer support is not enabled by default and some parts of it don't work well? Could the gstreamer support be removed here? - https://github.com/NixOS/nixpkgs/pull/50481
- [x] `transcribe` - I think it should be possible to update the package and switch to new gstreamer and drop the `gst-ffmpeg` dependency - https://github.com/NixOS/nixpkgs/pull/50337
- [x] `tor-browser-bundle{-bin}` - don't know what to do with those.. - https://github.com/NixOS/nixpkgs/pull/50373

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I verified things build on `x86_64-linux` but not tested much beyond that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50220
base-commit: cc74c0399ecee6291b25084c17a5e355671263d9
