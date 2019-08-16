From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Fri, 16 Aug 2019 08:36:23 +0000
Message-ID: <61851.c521933441@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-521933441
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.das_watchdog.enable = true;
```

I never used `das_watchdog` and don't know how well it works.

I used the one of the Linux kernel:
https://www.kernel.org/doc/Documentation/lockup-watchdogs.txt (mentioned in my comment above).
And IIRC I also changed a few other settings for easier debugging, etc. but I don't have the kernel configuration anymore (it was a few years ago at the time I was using Gentoo).

> How else should I go about debugging why NixOS is freezing?

I think your best shot is to search for guides, blog posts, documentation, etc. (there are different approaches to debug freezes/lockups) and you might have to try out various approaches. But like I said, it's tricky :o

A quick search gave me e.g. the following (but please note that I didn't have a closer look, i.e. these are only examples and not particular recommendations):
- Overview of different techniques: https://www.av8n.com/computer/htm/kernel-lockup.htm
- General debugging tricks: https://wiki.ubuntu.com/Kernel/KernelDebuggingTricks
- Netconsole: https://linuxlizard.com/2018/09/11/debugging-a-linux-hard-lockup/
- ... (seems like there aren't as many guides as I thought :o)
