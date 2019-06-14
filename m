From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Enable kernel config option for raw HID devices
Date: Fri, 14 Jun 2019 22:31:42 +0000
Message-ID: <63142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63142
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Uninterruptable Power Supplies (accessed via things like `apcupsd` and `apctest`) such as APC's USB models show up as HID devices, but are not explicitely _HID_ devices (and need to be communicated to in RAW). Annoyingly, this requires a non-standard build flag to be set at kernel build time to get them to work, otherwise `apcupsd` just sits and complains about an unavailable UPS.

You also get some relevant scrollback in dmesg:
```
[  890.567023] usb 1-1.1.2: new low-speed USB device number 6 using dwc2
[  890.891728] hid-generic 0003:051D:0002.0002: device has no listeners, quitting
```

###### Things done

Set the `USB_HIDDEV` kernel build flag to `yes`. More information on this flag: https://cateee.net/lkddb/web-lkddb/USB_HIDDEV.html

I'm 99.9% confident that this won't have any adverse effect on any system; it's purely additive, and just exposes these devices on `/dev/usb/hiddevX`. The flag was added way back in 2.6.22 (and even earlier). Willing to be proved wrong.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63142
base-commit: e0818a15305561ea1ebe36203d914465fd71453d
