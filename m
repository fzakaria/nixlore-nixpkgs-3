From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 24 Feb 2015 23:36:36 +0000
Message-ID: <4678.c75874051@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75874051
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry for the confusion. Ignore the ramblings of yesterday. It seems the be working reliably now here. I'm guessing I mixed up x86_64 and i686 (building `iso_minimal` instead of `iso_minimal.x86_64-linux`), which is why only UEFI wouldn't work.
- bootUefiUsb unit-test succeeds
- Qemu on iso_minimal.x86_64 boots
- iso_minimal.x86_64 on a USB thumbdrive on my desktop boots. Tested this multiple times. No random failings.

It doesn't explain why things didn't work before with @lethalman's image. I'm interested whether @lethalman generates the same image that also works reliably on UEFI with the current version of this PR.
