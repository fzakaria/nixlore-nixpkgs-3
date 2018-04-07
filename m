From: "LSLeary" <LSLeary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Sat, 07 Apr 2018 00:17:40 +0000
Message-ID: <38477.c379417134@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-379417134
X-GitHub-Login: LSLeary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. My workaround was to temporarily set
```
boot.loader.efi.canTouchEfiVariables = false;
```
after which the install would succeed but not write the boot-listing efivar. Then I manually created that efivar with efibootmgr. I imagine the command would have worked from the installation media, but I'm not sure since I ran it in Debian.
```
efibootmgr -c -d /dev/sdb -p 9 -L "SystemD" -l "\efi\systemd\systemd-bootx64.efi"
```
(on my system the EFI boot partition is /dev/sdb9)

There were also *.efi files generated in \efi\nixos, but I didn't try any since it booted with this.
