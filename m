From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libinput: 1.2.3 -> 1.3.0
Date: Tue, 10 May 2016 10:51:22 +0000
Message-ID: <15351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15351
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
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

> libinput 1.3 is now available.
> 
> The main addition over 1.2 is support for so-called tablet pads, i.e.
> the actual tablet part of a graphics tablet. This concludes the graphics
> tablet work in libinput, we are now feature-complete.
> Since the rc2 we only had a documentation change, so below is the
> announcement for 1.3rc1.
> 
> Tablet pads feature three input sources - buttons, rings and strips. Rings
> and strips provide data in degrees and normalized, respectively, with a
> similar "source" system as we already offer for pointer axis sources.
> Buttons are just that, a sequential list of buttons starting at index 0 -
> this is a notable departure from the linux/input.h event codes we use in the
> pointer and the tablet tool interface.
> 
> The second notable addition are middle buttons for touchpads with a software
> button area. Previously, a middle button could be triggered by pressing with
> a finger in the left and right button area simultanously. Unfortunately, too
> many touchpads are unable to reliably detect both fingers. The middle button
> area is always available when software buttons are enabled and encompasses
> the center 15-20mm on the touchpad.
> 
> We already had middle button scrolling available on trackpoints, with this
> release middle button emulation now works as well. Thus, scrolling is
> available on trackpoints that don't have a physical middle button.
> 
> Finally, touchscreens that have a fuzz value set on the kernel device are
> now defuzzed in libinput, thus stopping pointer wobbles previously seen when
> holding the finger still. Note that libinput does not _set_ the fuzz value,
> it merely uses it. Employ a udev rule or hwdb entry to set this on your
> device if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15351
base-commit: d2387e3c4a71ee83f29733710bd9af7ca0a7ce49
