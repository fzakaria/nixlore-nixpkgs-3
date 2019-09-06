From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minecraft: Launcher is stuck at "Preparing..."
Date: Fri, 06 Sep 2019 10:51:15 +0000
Message-ID: <68123.c528808466@nixpkgs.nixlore.dev>
In-Reply-To: <68123@nixpkgs.nixlore.dev>
References: <68123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68123#issuecomment-528808466
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterix Perhaps you meant to comment in https://github.com/NixOS/nixpkgs/pull/68175/? I'm just noticing that while nixpkgs doesn't use the Flatpak thing, we still had the intention of providing a prebuilt package for the launcher. Because of [a problem](https://github.com/NixOS/nixpkgs/pull/47237) however, this never actually worked. I'll make sure that in above PR we switch from `unfreeRedistributable` as a license to `unfree` such that no altered version will ever be provided by the build servers, so users will continue to have to let their machine patch it locally.

Having the icon at a fixed url would be great yeah (preferably a versioned url in case it ever changes), or even included in `https://launcher.mojang.com/download/linux/x86_64/minecraft-launcher_${version}.tar.gz` (probably won't work well because of its structure though).

Nice to have someone from the Mojang team here :D
