From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: Changed install flag from PREFIX to DESTDIR, deleted unneeded Makefile
Date: Wed, 28 Mar 2018 00:48:05 +0000
Message-ID: <37954.c376722455@nixpkgs.nixlore.dev>
In-Reply-To: <37954@nixpkgs.nixlore.dev>
References: <37954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37954#issuecomment-376722455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is what we want:

```
[nix-shell:~/git/nixpkgs]$ find /nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools/hooks
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools/hooks/bcachefs
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools/scripts
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools/scripts/local-premount
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/etc/initramfs-tools/scripts/local-premount/bcachefs
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/share
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/share/man
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/share/man/man8
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/share/man/man8/bcachefs.8
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/sbin
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/sbin/bcachefs
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/sbin/mkfs.bcachefs
/nix/store/nraz5llxz6d7c4z6fca4gjb55br1fl1z-bcachefs-tools-unstable-2018-03-20/usr/local/sbin/fsck.bcachefs
```

`usr/local/sbin` is not added to PATH.
