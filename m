From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 18 Feb 2018 23:08:56 +0000
Message-ID: <35065.c366556815@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366556815
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes two problems for me:
* thunderbolt timeout in test (as you mention)
* doesn't just hang when I request it perform an update! :+1: 

First update attempt it refused because I wasn't on A/C, great,
this time around it fails due to an attempt to write to the nix store (instead of system equivalent?):

```
UEFI firmware update failed: {error #0} libfwup.c:1513 get_fd_and_media_path(): mkostemps(/nix/store/hkw69gi94wq50adlpdyqi63iiy5wyk9q-fwupdate-10/boot/EFI/nixos/fw/fwupdate-5KbgKy.cap) failed: Read-only file system
```

Which would appear to be the result of setting `ESPMOUNTPOINT` to` $out/boot`:
https://github.com/NixOS/nixpkgs/pull/35065/commits/bba87ad763a74ac2217d0290c6860798ade5e8f5#diff-529194568589c1038f6ec87fc87f2397R27

Dropping this variable causes the fwupdate installation to fail, as it attempts to copy "fw-update" onto /boot"... which is of course no good either.

I'm not sure of a good solution, and since previous versions of fwupd didn't work I'm not sure if this is a regression in terms of functionality on NixOS or not.  If it's not or it's too difficult to fix I understand, but thought I'd report anyway :+1:.
