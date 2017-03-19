From: "yuriy-yarosh" <yuriy-yarosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS install-grub.pl script doesn't handle GPT bios boot partition
Date: Sun, 19 Mar 2017 20:24:11 +0000
Message-ID: <24065.c287644642@nixpkgs.nixlore.dev>
In-Reply-To: <24065@nixpkgs.nixlore.dev>
References: <24065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24065#issuecomment-287644642
X-GitHub-Login: yuriy-yarosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya well, device naming had been changed like several times already - there are distro's that just can't keep up with all the `enp0s3` stuff. I do not understand how, and why device naming could be an actual issue.

GPT and ESP are very common nowadays, there's nothing really advanced about it.

`install-grub.pl` could simply check the partition GUID with `blkid -p` which would be always `21686148-6449-6E6F-744E-656564454649` for the bios boot partition. Which is in fact an ASCII string `Hah!IdontNeedEFI`. So, there's nothing really complicated about it :D
