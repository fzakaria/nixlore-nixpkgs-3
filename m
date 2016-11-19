From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Sat, 19 Nov 2016 22:24:52 +0000
Message-ID: <9735.c261743755@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-261743755
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [this commit](https://github.com/NixOS/nixpkgs/commit/dd98b6fb9f35544201ed66733af40ff822ba8c36), I think, the LXC container might be unusable. The symptoms will be that once attached (through `lxc-attach`), no commands are available, `/run/current-system` being nowhere to be found.

A fix that works, is to let LXC mount `/run`, which would normally be mounted by the stage1 script. (The LXC container starts at stage2.) Adding a `lxc.mount.entry` config is fine, otherwise adding to the fstab used by `lxc.mount` would work too.

```
lxc.mount.entry = tmpfs run     tmpfs   rw,nodev,size=255648k,mode=755  0       0
```

Be sure to use `run` and not `/run` or else LXC will ignore the mountpoint.

Otherwise, it _seems_ everything else provided by @alexander255 works. Thanks @alexander255 !
