From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Sun, 19 Aug 2018 03:30:49 +0000
Message-ID: <29139.c414100572@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414100572
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's it.  Editing the kernel parameters via grub to add `systemd.log_level=debug`, I get:

```
Aug 18 23:28:02 alpha systemd-fstab-generator[712]: Checking was requested for /dev/mapper/maingroup-home, but fsck.ext4 does not exist.
```
