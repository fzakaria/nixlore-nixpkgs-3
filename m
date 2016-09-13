From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Tue, 13 Sep 2016 19:30:39 +0000
Message-ID: <18209.c246796588@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246796588
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar looking at http://hydra.nixos.org/build/40496245 in the raw log:
```
machine# Unknown partition table signature
machine# [  856.479515] blk_update_request: I/O error, dev fd0, sector 0
machine# [  856.480923] floppy: error -5 while reading block 0
machine# [  856.489929] grub[19699]: segfault at 0 ip   (null) sp bfad0604 error 4 in grub[8048000+2b000]
machine# /nix/store/8mzqd12byvk327m5xmfy9kkzf9587cca-grub-0.97-patch-1.12/sbin/grub-install: line 448: 19699 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
machine# root $root_drive
machine# setup $force_lba --stage2=$grubdir/stage2 --prefix=$grub_prefix $install_drive
machine# quit
machine# EOF
```
Is that supposed to happen?
