From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 19:48:44 +0000
Message-ID: <88093.rc646028925@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc646007973@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc646007973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r646028925
X-GitHub-Login: SuperSandro2000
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

It isn't really that much more work and sed fails silently. substituteInPlace at least prints a warning.
