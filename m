From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 09:06:35 +0000
Message-ID: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest stable version from the 5.1 branch. Also fixes compilation of the host driver on 4.15.

Changelog:

     * GUI: mouse events did not reach host windows behind the transparent VM window (Mac OS X hosts only; bug #16246)
     * Audio: fixed accidental crashes when using the AC'97 sound emulation (bug #16959)
     * Audio: fixed crash when default input or output devices have changed (bugs #16968, #16969, #17004)
     * Audio: fixed recording when using the ALSA backend
     * Audio: fixed handle leak when using the OSS backend
     * E1000: fixed a crash related to VLAN traffic over internal network (5.1.26 regression; bug #16960)
     * NAT: apply --natbindip1 to TCP connections (bug #16478)
     * OVF: when importing an appliance with XHCI controller, don't add an OHCI controller.
     * Mac OS X hosts: fixed a GUI crash if Spotlight is used from file dialogs (5.1.20 regression; bugs #16935, #16953)
     * Linux hosts: fixed creating fixed sized VDI images (bug #17010)
     * Linux hosts / guests: fixes for Linux 4.4 of openSUSE Leap 42.3 (bug #16966)
     * Bridged networking: align outgoing packet at word boundary, preventing Windows host crash in MsLbfoProvider.
     * Linux Additions: kernel drm driver support for custom EL7 Linux 3.10 kernel
     * Solaris Additions: hide an informational message on the bootup console
     * GUI: translation updates
     * GUI: Fixed double mouse cursor when using mouse integration without Guest Additions, actually a Qt 5.6 bug fixed with QT 5.6.3 (Mac OS X hosts only; bug #15610)
     * Solaris hosts: allow increasing MTU size for host-only adapter to 9706 bytes to support jumbo frames
     * Linux hosts: glibc 2.26 compile fix
     * Windows Additions: 3D related crash fix (bugs #17082, #17092)
     * GUI: fixed occasional screen corruption when host screen resolution is changed
     * User interface: increase proposed disk size when creating new VMs for Windows 7 and newer
     * Serial: fixed broken communication with certain devices on Linux hosts
     * VMM: Fixed problems using 256MB VRAM in raw-mode VMs
     * Audio: added HDA support for more exotic guests (e.g. Haiku)
     * Audio: fixed playback with ALSA backend (5.1.28 regression)
     * USB/OHCI: fixed a problem where OHCI emulation might sporadically drop data transfers
     * Windows hosts: VirtualBoxManager in the Python API no longer calls CoUninitialize when destroyed
     * Linux hosts: fixed VBoxNetFlt kernel module compilation failure with Linux kernel 4.14
     * Linux guests: fixed kernel module compilation and other problems with Linux kernel 4.14

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34758
base-commit: e18442d46621ee7e1204db0b14025621a9d49cbd
