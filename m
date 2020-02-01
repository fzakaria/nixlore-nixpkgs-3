From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Sat, 01 Feb 2020 14:18:26 +0000
Message-ID: <78031.c581034423@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-581034423
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem.
I suspect the abiCompat problem is the result of nixos-19.09 using xorg-server 1.20.* instead of 1.19.* .
Regarding the second (kernelPackages) problem: I don't think this is a bug, but the result of amdgpu-pro containing closed-source components, which requires a specific kernel.

I don't have time at the moment, but will try to have a look in a week or so.
