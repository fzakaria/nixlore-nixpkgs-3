From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Wed, 05 Dec 2018 23:37:33 +0000
Message-ID: <47474.c444692997@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-444692997
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, for now I have opted to simply disable tmpfs /tmp . I was convinced by this thread on the Debian mailing list https://lists.debian.org/debian-devel/2012/06/msg00311.html . It's possible for me to get the applications I want using tmpfs rather than disk-based temporary storage in other ways than mount tmpfs on /tmp. In the past, it has been better for me to use tmpfs tmp, because it works for multiple applications, and felt like a clean solution on other distros. In my case, the purpose behind using tmpfs here is mostly for somewhat-large file (or files that could end up being large) which are slow on hard-drive and wasteful on solid-state.

------------
> Would be great if someone could explain the reason for the dependency.
> 
> [tmp.nix](https://github.com/NixOS/nixpkgs/commit/63d259df32ab969c46aa839a77e8d86cb8f734cf#diff-fd47ccbf7920508a928846b759d1bb64) was added back in 2014 and has never been modified, and it seems to be just activating a service that comes with systemd, so it's unlikely that someone here has actually made the decision to make `tmp.mount` depend on `swap.target`, that reasoning needs to be found in the systemd history.

I really am not sure, but to me, it seems that the dependency issue does not come from the systemd unit or tmp.nix, it comes from [zram.nix](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/nixos/modules/config/zram.nix)
On other systems I setup zram with a simpler systemd unit and an entry in fstab. 

If it helps anyone, here are the messages I have logged from this issue:
```
systemd[1]: sysinit.target: Found ordering cycle on systemd-timesyncd.service/start
systemd[1]: sysinit.target: Found dependency on tmp.mount/start
systemd[1]: sysinit.target: Found dependency on swap.target/start
systemd[1]: sysinit.target: Found dependency on dev-zram0.swap/start
systemd[1]: sysinit.target: Found dependency on zram-init-zram0.service/start
systemd[1]: sysinit.target: Found dependency on basic.target/start
systemd[1]: sysinit.target: Found dependency on sockets.target/start
```

Looking further, I ran this:
```
# systemctl list-dependencies sockets.target
sockets.target
● ├─docker.socket
● ├─nix-daemon.socket
● ├─systemd-initctl.socket
● ├─systemd-journald-audit.socket
● ├─systemd-journald-dev-log.socket
● ├─systemd-journald.socket
● ├─systemd-udevd-control.socket
● ├─systemd-udevd-kernel.socket
● ├─virtlockd.socket
● └─virtlogd.socket
```
which shows `sockets.target` includes `nix-daemon.socket`, if you look at nix-daemon.socket, it requires `systemd-timesyncd.service`
So this is the cycle that is being referenced by the systemd messages.

I'm still not sure of a proper solution. It seems to me that this problem should occur any time someone enables both zram and tmpfs tmp on NixOs though, so worst case, this problem could be documented and people could know to avoid mixing those settings, or maybe they could be mutually exclusive options. Of course, it would be better to fix the dependency cycle, but I personally don't know the right way to do it.
