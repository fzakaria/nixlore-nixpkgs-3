From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update installation script to hint at mis-labeled USB stick
Date: Fri, 31 Jan 2020 23:37:21 +0000
Message-ID: <78974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78974
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See note in https://nixos.wiki/wiki/NixOS_Installation_Guide/Unetbootin

When creating a USB stick from an ISO through Unetbootin, sometimes the USB stick isn't re-labeled. This will cause the [stage 1 init script](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh) to fail with weird and unclear error messages, complaining about some unrelated drive failing to mount (in my case an SD-card reader with nothing in it).

Perhaps a note could be added that simply states something along the lines of "Device with label $label not found, please verify device label" would be useful for the dummies like me who read over the note?

### Steps to reproduce

Use Unetbootin to flash an iso to a USB stick (I'm on MacOSX), observe that the device label does not change. Then, try to boot from that device. (In my case, on a Macbook Air.)

## Technical details

(Not on NixOS yet, unfortunately.)

Unetbootin was run on OSX, probably under similar circumstances to those that prompted that note to appear in the wiki.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78974
