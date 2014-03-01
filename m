From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos: robustness of device mounts
Date: Sat, 01 Mar 2014 10:04:26 +0000
Message-ID: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I got a drive device renamed that contained an inessential mount [1]. As a result, booting into any previous config was quite impossible, and it took me hours to rescue from this deadlock. I don't really understand the boot process, but some things struck me as wrong:
- the job for bringing up the non-existent device/fs was taking tens of seconds to fail (it would even make shutdown take roughly a minute),
- attempting to ignore the error by ^D wouldn't work,
- other essential services failed, e.g. logind, dhcpcd, wpa_supplicant (no idea why, they were OK with the mount working);
- in emergency shell, any attempt to start the failed devices, or e.g. start dhcpcd by hand resulted in the shell not responding to anything (except Ctrl+Alt+Del).

Would you enlighten me on this issue?

[1] Unrelated thing -- how it originated: I deleted one fs partition in gparted, and it automagically renamed my /dev/sda10 to /dev/sda9 (I don't know why). As HW detection in nixos doesn't add mounts by label name, it resulted in configs not finding it (I had hand-config for mount-by-label before, but I deleted that when detection added the same mounts).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1858
