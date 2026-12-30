From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Wed, 30 Dec 2026 13:49:26 +0000
Message-ID: <583349.c8222959604@nixpkgs.nixlore.dev>
In-Reply-To: <583349@nixpkgs.nixlore.dev>
References: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349#issuecomment-8222959604
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sending that upstream.

I also spotted https://lore.kernel.org/all/20261223-rk3576-load-addr-v3-0-7060581565ad@flipper.net/ which might fix this for Rockchip boards once and for all, so your patch might end up superseded. Either way it'll be a few months before that is released, so I'm happy to carry the inline patch in nixpkgs.

If you update the patch to the aligned addresses you tested on hardware, I'll merge it.

FYI, rock64-rk3328_defconfig already supports UEFI, so switching to https://wiki.nixos.org/wiki/NixOS_on_ARM#UEFI avoids these load-address collisions altogether if you ever feel like trying it. Tricky to migrate in-place though.
