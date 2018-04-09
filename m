From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux kernel generic: use passAsFile for kernelConfig
Date: Mon, 09 Apr 2018 10:52:38 +0000
Message-ID: <38626.c379712518@nixpkgs.nixlore.dev>
In-Reply-To: <38626@nixpkgs.nixlore.dev>
References: <38626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38626#issuecomment-379712518
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aye, I found that file/function/derivation(?) but I haven't the faintest idea of how to use it.
I found a lot of deprecated examples (stuff that no longer work with generic build trying to override the stdenv.platform.kernelExtraConfig, one that finally worked with that but forced me to set a specific kernel version, someone that pointed me to boot.kernelPatches instead... a 404 wiki page about kernel configuration in nix.. But really not much about manual config)

I'm somewhat new to nix but had no problem whatsoever tweaking other packages or the config in general, partly because I've been doing what nix does with my /opt manually for ages so it feels great to have this automated, but I've really been struggling with the kernel these past few days.
Even this ultimately isn't working well enough for me - nix is trying to build two kernels with both the default config and with the config + kernelPatches' config merged in, and I have no idea why, but since my reason for doing this was that I can't rebuild the default config easily (doesn't fit in my tmpfs /tmp) I'm a bit screwed.

Anyway, I'm just mostly venting out at this point but it's been quite frustrating, these kernel packages could use some documentation love eventually and I'll get back to it .... later.
