From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE - no audio devices listed
Date: Wed, 06 Sep 2017 15:22:09 +0000
Message-ID: <29056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29056
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using current unstable of nixos and I noticed, that with the current 18.03 there are no audio devices listed in the KDE Multimedia systemsettings.

Screenshot: https://images.sjau.ch/img/a1ea5b00.png

However, running pactl list short sources from the cli shows them all:
```
hyper@subi:~$ pactl list short sources
0       alsa_output.pci-0000_00_03.0.hdmi-stereo.monitor        module-alsa-card.c      s16le 2ch 44100Hz       SUSPENDED
1       alsa_output.usb-Logitech_Logitech_Wireless_Headset_88C626973B0E-00.analog-stereo.monitor        module-alsa-card.c      s16le 2ch 48000Hz       SUSPENDED
2       alsa_input.usb-Logitech_Logitech_Wireless_Headset_88C626973B0E-00.analog-mono   module-alsa-card.c      s16le 1ch 48000Hz       SUSPENDED
3       alsa_output.pci-0000_00_1b.0.analog-stereo.monitor      module-alsa-card.c      s16le 2ch 48000Hz       SUSPENDED
4       alsa_input.pci-0000_00_1b.0.analog-stereo       module-alsa-card.c      s16le 2ch 44100Hz       SUSPENDED
```
Also, the KDE Multimedia settings do not have any backend enabled. I also tried to add
```phonon-backend-gstreamer```
to my configuration.nix but it didn't change anything.

### Steps to reproduce

Use this configuration.nix to get KDE etc. installed: https://github.com/sjau/nixos/blob/master/configuration.nix

Open Kicker -> type "systemsettings" -> got to Multimedia -> Select "Audio and Video"

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

18.03pre114421.799435b7ca (Impala)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.14

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"18.03pre114421.799435b7ca"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29056
