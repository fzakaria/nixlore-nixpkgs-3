From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 18:47:56 +0000
Message-ID: <7869.c102834453@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102834453
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, I managed to get a successful build!

I used some parts from the `amazon-image.nix`-file that had not been implemented in the `nova-image.nix`-file

```
sent 910,072,983 bytes  received 672,944 bytes  2,905,090.68 bytes/sec
total size is 907,457,071  speedup is 1.00
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/vda...
Installing for i386-pc platform.
Installation finished. No error reported.
[  356.141634] reboot: Power down
/nix/store/hh13yv3hbif0dnxyg99nf9dmk1xpr8mx-nova-image
```

I'll create a new PR with the changes I made to the nova builder. 

Thanks for the help @nbp
