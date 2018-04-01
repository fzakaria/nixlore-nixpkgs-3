From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Sun, 01 Apr 2018 09:33:57 +0000
Message-ID: <38116.c377774742@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-377774742
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clayt0nk Have you tested the sticks for reliability?
I have several sticks that I disposed of because with the time they started to wear out and produce errors on transfer.  Notice that @dezgeg  has tested the image in VM and it worked. Some chances there is a problem with hardware.

I usually do this test prior to using the stick for images:
1. mount the sticks into the system and format them with new fs
2. lsblk  (for the size of the sticks)
3. dd if=/dev/zero of=~/testimg.img bs=1M count=xxxK  ;where xxx=<amount of gigabytes your stick has, minus few. For example, if lsusb reports your stick as 16G, try 14K there.
4. sync  ;and wait.

after this:
1. md5sum of the testimg.img on your sdd/hdd.
2. cp the file into the usb and md5sum it there, compare
3. rm the file from ~/testimg.img and cp it from usb to your  ~. md5sum again.
all three md5sums should match. If they don't match, then stick can be disposed of.
