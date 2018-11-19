From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:29:02 +0000
Message-ID: <48423.rc234820876@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc234790452@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc234790452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234820876
X-GitHub-Login: charles-dyfis-net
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

...one thing that *is* an open issue (with the module as well, not just the wrapper) is that it looks like bees no longer requires a power-of-2 multiplier, but now permits hash table sizes that are any multiple of 16MB.
