From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Tue, 01 Jul 2014 01:25:41 +0000
Message-ID: <3125.c47607386@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47607386
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I ran through your instructions @wizeman, it seems to all work. However on bootup I can see that there's an error.

It asks me to run: `systemctl status zfs-mount.service`.

I run it and it gives me this (this is after everything is setup and I'm booting off hardisk with a ZFS root):

![screenshot at 11-20-51](https://cloud.githubusercontent.com/assets/640797/3438035/4d0f98fc-00be-11e4-89a5-993aad2a75a5.png)

So why is ZFS still failing to mount things? The error message is:

```
nixos zfs [1275]: cannot mount '/': directory is not empty
nixos systemd[1]: zfs-mount.service: main process exited, code=exited, status=1/FAILURE
nixos systemd[1]: Failed to start Mount ZFS Volumes
```
