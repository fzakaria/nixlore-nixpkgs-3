From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 17:47:31 +0000
Message-ID: <73494.c554658838@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-554658838
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know of any other drivers that use systemd-based power management, so if it is just a nvidia thing, keeping it under hardware.nvidia is probably the better way to do this.

Agreed

>  Before this use to also effect it when the monitor brightness was 0 but this was fixed by HardDPMS and fixes in the driver I believe.
I have an OLED screen so I am not sure if this is making an impact (OLED screens technically don't have brightness so the standard kernel way of configuring brightness doesn't work on them).

I also tried looking at dmesg/journalctl and I couldn't actually find any errors when trying to resume from hibernate, so the screen just being "off" could be the issue.

Also judging from what NVidia is saying about this, i.e.
> However, these allocations are collectively large, and typically cannot be evicted. Since the amount of system memory available to drivers at suspend time is often insufficient to accommodate large copies of video memory, the NVIDIA kernel drivers are designed to act conservatively, and normally only save essential video memory allocations.

> The resulting loss of video memory contents is partially compensated for by the user-space NVIDIA drivers, and by some applications, but can lead to failures such as rendering corruption and application crashes upon exit from power management cycles.

Another theoretical reason why the default power management doesn't work is due to limitations of memory in the kernel memory and the memory of the graphics card that I have is quite high (4 GB of VRAM). It would be good to figure out if Archlinux is using the systemd style of power management.

> Before this use to also effect it when the monitor brightness was 0 but this was fixed by HardDPMS and fixes in the driver I believe.

Is HardDPMS on by default now?

Also fwiw, hibernate works flawlessly, its only suspend thats the issue.
