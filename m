From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Sun, 29 Mar 2020 15:50:02 +0000
Message-ID: <83694.c605657381@nixpkgs.nixlore.dev>
In-Reply-To: <83694@nixpkgs.nixlore.dev>
References: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694#issuecomment-605657381
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.launchpad.net/ubuntu/+source/linux/+bug/194676 has some references to other distros, and how they set these values.

I think if there's a more permissive, still secure and more useful value, we should just PR this to systemd, and downstream distros could decide whether they agree with the reasoning or not.

`438` (Debian) breaks down to the following:
```
  +        2 =   0x2 - enable control of console logging level
  +        4 =   0x4 - enable control of keyboard (SAK, unraw)
           8 =   0x8 - enable debugging dumps of processes etc.
  +       16 =  0x10 - enable sync command
  +       32 =  0x20 - enable remount read-only
          64 =  0x40 - enable signalling of processes (term, kill, oom-kill)
  +      128 =  0x80 - allow reboot/poweroff
  +      256 = 0x100 - allow nicing of all RT tasks
```

I'm not so sure if `0x2` and `0x4` could leak private things, or trick the user into typing passwords where they don't want to. Do they provide benefit? So far, I've only uses SysRq to reboot "a bit more safe than just powercycling", by using remount-ro, sync and reboot - which should be safe and most helpful in situations where you'd want to use SysRq keys.

Ubuntu sets its defaults to `176`, which disables `0x2` and `0x4`, as well as the nicing of all RT tasks.
I had to look up the shortcut for `256` (it's `n`), not sure if we want that. (I'm thinking about some industrial applications with hard rt requirements, and a keyboard standing around)

What do you think about `176`?
