From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Booting new installation fails
Date: Tue, 21 Feb 2017 16:29:26 +0000
Message-ID: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I got a new SSD for my Thinkpad X220 and installed it from the previous setup (nixos unstable).

It fails booting, it either drops into emergency mode - (I don't know why, but I guess because of https://github.com/NixOS/nixpkgs/issues/20353) - or it hangs during boot with the same message as when it drops into emergency mode:

![img_20170221_172133](https://cloud.githubusercontent.com/assets/427866/23173897/f7850cae-f85a-11e6-8c42-27969540586c.jpg)

I'm at loss right now because I fail to see what went wrong here.

Details which might be important:

* /dev/sda1 is fat32 and should be mounted in /boot
* /dev/sda2 is luks encrypted ext4 and should be mounted in / (decrypting during boot works)
* No other partitions

In generation 3 (which fails into emergency mode), /boot does not get mounted properly. This should be fixed in generation 11, but when booting 11, it results in what you see in the image.

I'd provide more information if needed, of course.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23050
