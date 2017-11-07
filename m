From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Tue, 07 Nov 2017 14:01:36 +0000
Message-ID: <30252.c342490756@nixpkgs.nixlore.dev>
In-Reply-To: <30252@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#issuecomment-342490756
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service now builds and runs but there are some errors in the journal:

```
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: failed to load remote fwupd: Failed to parse /nix/store/8q2ip5d58h1nwvq5dda3qrppdlhg44hg-fwupd-1.0.0/share/fwupd/remotes.d/fwupd/metadata.xml file: cannot process file of type text/plain
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to startup dell: Firmware updating not supported
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to startup amt: Unable to find a ME interface
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to coldplug synapticsmst: MST firmware updating not supported by OEM
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to coldplug raspberrypi: Raspberry PI firmware updating not supported, no /boot/start.elf
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to coldplug thunderbolt_power: missing kernel support for intel-wmi-thunderbolt
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: disabling plugin because: failed to coldplug uefi: UEFI firmware updating not supported
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: using plugins: steelseries, ebitdo, altos, unifying, udev, upower, thunderbolt, dfu
Nov 07 13:57:59 nixos .fwupd-wrapped[1064]: Daemon ready for requests
```
