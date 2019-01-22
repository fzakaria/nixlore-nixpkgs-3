From: "allowthere" <allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernal panics when virtualbox installed
Date: Tue, 22 Jan 2019 18:46:55 +0000
Message-ID: <54450.c456516166@nixpkgs.nixlore.dev>
In-Reply-To: <54450@nixpkgs.nixlore.dev>
References: <54450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54450#issuecomment-456516166
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. It was my error.

What happened was that when I _first_ installed up nixos, I didn't mount /boot when running nixos-generate-config. I mounted it later in the install process, but it was never documented in hardware-configuration.nix. 

So when I booted into nixos, everything worked well. Except when I restarted after a `nixos-rebuild switch`, I would get a kernel panic. For some reason, sometimes the kernel panic was longer than my screen, so I couldn't get what caused it, so I thought it was virtalbox's fault (since that's the only thing I installed post-reboot). It turns out that nixos-rebuild wrote to /boot on the main partition (ZFS in my case), and on reboot it couldn't an init.

So I remounted it, switched to grub (from systemd), and it works fine now.

Sorry.
