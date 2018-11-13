From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 04:18:37 +0000
Message-ID: <50293.rc232893053@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.1ba9fd335d90@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.1ba9fd335d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r232893053
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
> @@ -0,0 +1,90 @@
> [...]
> +        mkdir -p "$prefix"
> +    fi
> +
> +    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
> +        buildFlags="${prefixKey:-prefix=}$prefix $buildFlags"
> +    fi
> +
> +    # Old bash empty array hack

I don't think the old bash empty array hack should be carried around any more. (You can replace `${sconsFlagsArray+"${sconsFlagsArray[@]}"}` with `${sconsFlagsArray[@]}"}`.)
