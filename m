From: "timoha" <timoha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option hardware.amdHybridGraphics.disable does not work
Date: Tue, 22 Nov 2016 07:50:47 +0000
Message-ID: <19775.c262170743@nixpkgs.nixlore.dev>
In-Reply-To: <19775@nixpkgs.nixlore.dev>
References: <19775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19775#issuecomment-262170743
X-GitHub-Login: timoha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but I also have MacbookPro8,2 and when setting `hardware.amdHybridGraphics.disable=true` the screen goes completely black. I've examined `journalctl` of the boot and got these errors that could be useful?

```
kernel: radeon 0000:01:00,0: Invalid ROM contents
kernel: radeon 0000:01:00,0: Invalid ROM contents
```

Also, when I tried manually running `echo DIGD > /sys/kernel/debug/vgaswitcheroo/switch`, it turned to black screen right away. However, setting back with `echo DIGD > /sys/kernel/debug/vgaswitcheroo/switch` it came back to console and `journalctl` didn't show any errors.

- System: NixOS 16.09.1066.417e04f (Flounder)
