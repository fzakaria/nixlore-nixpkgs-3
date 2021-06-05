From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 18:59:06 +0000
Message-ID: <88093.rc646024284@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc646007973@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc646007973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r646024284
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  patchPhase = ''
> +    sed -e 's@"mkswap"@"${utillinux}/bin/mkswap"@' \
> +      -e 's@"/sbin/swapon"@"${utillinux}/bin/swapon"@' \
> +      -e 's@"/sbin/swapoff"@"${utillinux}/bin/swapoff"@' \
> +      -i src/support.c src/swaps.c

@SuperSandro2000 that's a lot of extra work and I don't think it will be a problem, see https://github.com/NixOS/nixpkgs/pull/88093#discussion_r645970752
