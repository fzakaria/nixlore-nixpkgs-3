From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sun, 22 Feb 2015 23:07:27 +0000
Message-ID: <4678.c75469697@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75469697
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric, no I don't think so. I also haven't generated an image that didn't work, so I haven't pinpointed the problem. I only gathered that since the image @lethalman generated did not work on UEFI and the image I generated did work there must be something wrong with the version we built against. I based the syslinuxiso-patches on 2d19af8 and @lethalman on 96d6344.

So, it seemed to me that there was a problem introduced in master, after 2d19af8, that breaks UEFI. From what I understand from [iElectric's comment](https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-75447778), the UEFI problem resolved itself. I don't know this for sure, since I haven't heard of anyone giving it a try with a freshly generated image.

I'll rebase to the latest master and run the qemu-tests as well as hardware tests tomorrow.

That said, I think Hydra could be a huge help on this. It would help to get us all on the same line and having the resulting ISOs available for download to test on hardware. Being able to see exactly how to reproduce the build is another benefit.
