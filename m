From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Tue, 18 Apr 2017 15:06:26 +0000
Message-ID: <24913.c294874630@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-294874630
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue here is that mount isn't installed setuid; the Linux standard is that mount is setuid root, and then mount enforces permissions itself by only allowing non-root users to mount filesystems that are defined in /etc/fstab with the user option.  But Nix doesn't do that, so anything not running as root just can't mount filesystems.

~~I should try to figure out if there's a reason why Nix is nonstandard here.~~  See my next comment

In the meantime, you can add setuid mount/umount wrappers by putting the following in configuration.nix:
```nix
  security.wrappers = {
    mount.source = "${pkgs.utillinux}/bin/mount";
    umount.source = "${pkgs.utillinux}/bin/umount";
  };
```
