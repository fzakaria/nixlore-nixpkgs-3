From: "emsknock" <emsknock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.ssh not working after 19.09 upgrade
Date: Sun, 05 Apr 2026 18:41:05 +0000
Message-ID: <72048.c4189335248@nixpkgs.nixlore.dev>
In-Reply-To: <72048@nixpkgs.nixlore.dev>
References: <72048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72048#issuecomment-4189335248
X-GitHub-Login: emsknock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too and started digging.

The `boot.initrd.network.ssh.shell` value is written as the shell for root in `/etc/passwd` ([permalink](https://github.com/NixOS/nixpkgs/blob/bcd464ccd2a1a7cd09aa2f8d4ffba83b761b1d0e/nixos/modules/system/boot/initrd-ssh.nix#L261)) but when you boot into initrd and look at the `/etc/shells` file, only `/bin/ash` is listed by default. I haven't looked at OpenSSH's source but what I'd wager is happening is that server authenticates your client successfully but drops the connection immediately since the shell is invalid (see the description of [`shells(5)`](https://www.man7.org/linux/man-pages/man5/shells.5.html)) and that this is indistinguishable from a permission denied error for the SSH client.

I tested this hypothesis by adding `echo "/bin/cryptsetup-askpass" >> /etc/shells` into `boot.initrd.network.postCommands` and got the askpass prompt instead of the permission denied error!

That said, I'm not sure this is generally the best way to handle this. I'd instead look into using the [`command` option](https://www.ssh.com/academy/ssh/authorized-keys-openssh#command=%22cmd%22) on the authorised keys. This'd allow you to e.g. have a key that's restricted to askpass and another that gives you access to the initrd shell. In any case, I think the current doc comment on `boot.initrd.network.ssh.shell` that says ["Can be used to limit actions user can do" (sic)](https://github.com/NixOS/nixpkgs/blob/6201e203d09599479a3b3450ed24fa81537ebc4e/nixos/modules/system/boot/initrd-ssh.nix#L53) is really lacking.
