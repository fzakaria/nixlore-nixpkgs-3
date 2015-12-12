From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: long boot time on NixOS 15.09
Date: Sat, 12 Dec 2015 12:58:17 +0000
Message-ID: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated to NixOS 15.09. My current revision is f7006cd23bdfafa89538032d27b959fbac256cb4, but I use kernel 3.14 because of #9133.

The first thing I noticed is a very long boot time. On my laptop it takes 13 seconds (measured with stopwatch) from selecting boot configuration to seeing the full screen of text where first line is a message "early console in decompress kernel". After that the loading is almost instantaneous.

Also the loading process is quite ugly: the font is changing in the middle of the boot process (bold letters become lighter), screen resolution is changing.

I thought that probably splash image is a problem and I disabled it "boot.loader.grub.splashImage = null;". It turned out this is not the case. Boot time is the same and now I see black screen for the same 13 seconds.

Can I speed up boot process somehow? What is happening before the message "early console in decompress kernel" appears?

Can I prevent it from changing a font in the middle of boot process?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11650
