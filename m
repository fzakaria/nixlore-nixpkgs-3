From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add some ARM platforms
Date: Fri, 21 Apr 2017 08:14:05 +0000
Message-ID: <25035.rc112635010@nixpkgs.nixlore.dev>
In-Reply-To: <25035.rc112600484@nixpkgs.nixlore.dev>
References: <25035@nixpkgs.nixlore.dev> <25035.rc112600484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25035#discussion_r112635010
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -307,6 +340,43 @@ rec {
> [...]
> +    gcc = {
> +      cpu = "cortex-a9";
> +      fpu = "vfpv3";
> +      float = "hard";
> +    };
> +  };
> +
> +  utilite = {

@copumpkin It's been a long time since I got everything working, but you should find most of my notes in these files: https://github.com/elitak/nixos-utilite It can be quite tricky to get the thing booting with the default version of uboot they ship. The `ubootUtilite` attr in this commit will build a new image to replace the stock one, but I don't remember if it's essential. I think I just wanted it for uEnv.txt support. Good luck.

Edit: Oh I overlooked the fact that I had bootstrapped the entire system off of the ARMv7 packages made available on the wiki page about bootstrapping nixos, which took ages, so, in summary, the whole process is quite complex and requires reflashing uboot and rebuilding world several times if you don't have a rootfs image to start with. I can maybe image my host for you if you're still interested.
