From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Sat, 28 Sep 2019 05:46:15 +0000
Message-ID: <67465.c536156570@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-536156570
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to install NixOS 19.03 on a USB flash drive in BIOS mode (to boot from it some machine with Windows), and I am getting
```
error: while setting up the build environment: unable to bind mount '/home/alexey/.mnt/nix/store/0vq9ja754cj161nwq8b8945p5b94fhnj-NetworkManager.conf.drv.chroot': Permission denied
```

If i disable `networkmanager` in `configuration.nix`, i get the same error for `append-initrd-secrets`.

*Update.* I have repartitionned and reformatted the flash drive, and did some other tweaks, and now the error is gone and the installation worked.

*Update 2.* Now I have the same problem with a different flash drive in the same situation. I still do not know what fixed it the other time, again not sure what to try.

*Update 3.* I tried running `nixos-install` from NixOS 19.09 instead of 19.03, and the installation worked.

*Update 4.* Again the same problem, this time under NixOS 19.09.
