From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: add mark-broken script
Date: Wed, 15 Apr 2020 23:51:14 +0000
Message-ID: <85337.rc409199424@nixpkgs.nixlore.dev>
In-Reply-To: <85337.rc409198920@nixpkgs.nixlore.dev>
References: <85337@nixpkgs.nixlore.dev> <85337.rc409198920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85337#discussion_r409199424
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -0,0 +1,78 @@
> [...]
> +    exit 1
> +fi
> +
> +if [ -z $newValue ]; then
> +  newValue="true"
> +fi
> +
> +nixFile=$(nix-instantiate --eval --json -E "with import ./. {}; (builtins.unsafeGetAttrPos \"description\" claws.meta).file" | jq -r .)

Thanks :)
Just noticed and fixed it
