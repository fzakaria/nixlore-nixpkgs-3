From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:31:41 +0000
Message-ID: <48423.rc234821356@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc234790452@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc234790452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234821356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,104 @@
> [...]
> +  if [[ $piece = *=* ]]; then
> +    options[${piece%%=*}]=${piece#*=}
> +  else
> +    args+=( "$piece" )
> +  fi
> +done
> +
> +"do_$mode" options "${args[@]}"

@charles-dyfis-net Ah, well in that case it's even easier: `types.addCheck types.int (n: mod n 16 == 0)` (for the nix type)
