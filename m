From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Thu, 21 Jun 2018 22:06:28 +0000
Message-ID: <39225.c399258410@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-399258410
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[2bc2f688fdf8808de4f36be563ccdb0bde7c0c54](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2bc2f688fdf8808de4f36be563ccdb0bde7c0c54) is the first breaking commit for Nixos, which points to the stack protector settings. So, we are broken by the compiler and/or its settings.

Arch on my VM has `gcc (GCC) 8.1.1 20180531`, while Nixos has `gcc (GCC) 7.3.0`. I tried setting one of `CC_STACKPROTECTOR_(NONE|STRONG|REGULAR|AUTO)` and the others to no. Everything but NONE gives the same error, while NONE gives: 
```machine# [    4.320863] systemd[1]: [    4.322679] spl: Unknown symbol __stack_chk_fail (err 0)```

My hypothesis is that spl/zfs and the kernel use different stack-protector settings for compilation.
