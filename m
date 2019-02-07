From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 07 Feb 2019 01:43:48 +0000
Message-ID: <22014.c461258737@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461258737
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find confirmation that it should work, so I'll assume that the lack of serial and HDMI output might point towards it being just different enough that Raspberry Pi 3B[+] support is not enough.

Though (now that I have confirmation it was indeed the 3B+) I have checked some more, [and it looks like the 3 A+ thing was added in December to u-boot](http://git.denx.de/?p=u-boot.git;a=commit;h=9981c60ef583f3608eff8ab4837198f72240ea17).

Let's build you a recent u-boot!!

 * * *

Apply PR #55369 to a fairly recent nixpkgs checkout
```
curl -L https://github.com/NixOS/nixpkgs/pull/55369.patch | git apply
```
Cross-build u-boot (maybe the invocation is clumsy, but heck, it works)
```
nix-build -I nixpkgs=/Users/samuel/tmp/nixpkgs/nixpkgs -E 'let plat = (import <nixpkgs> {}).pkgsCross.aarch64-multiplatform; in plat.ubootRaspberryPi3_64bit'
```
Not sure if the build will be for more than u-boot itself, but if it's u-boot itself, don't even put the kettle one, it's going to end quickly.
```
~/tmp/nixpkgs/nixpkgs $ ls -l result/
total 452
-r-xr-xr-x 1 root root 462384 Dec 31  1969 u-boot.bin
```
Simply replace the `u-boot.bin` from the FAT partition with this one, and report back.
