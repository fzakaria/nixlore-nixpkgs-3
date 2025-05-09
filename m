From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Fri, 09 May 2025 02:07:08 +0000
Message-ID: <39665.c2864882437@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-2864882437
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just experienced this on unstable 25.05....

Was replacing/recovering my root drive because zfs was panicking on mount, so had to drop to a live usb, and as I was reinstalling my bootloader, this happened (dns not working, cache inaccesible, inside of nixos-enter)

`mount -o bind,ro /etc/resolv.conf /mnt/etc/resolv.conf` worked for me.
