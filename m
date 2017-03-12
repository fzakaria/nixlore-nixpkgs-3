From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Sun, 12 Mar 2017 23:38:15 +0000
Message-ID: <23414.rc105572737@nixpkgs.nixlore.dev>
In-Reply-To: <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev> <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#discussion_r105572737
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,120 @@
> [...]
> +    echo -n "$link"
> +}
> +
> +profile=$(try_readlink ~/.nix-profile)
> +
> +case $# in
> +    1)
> +        OPT_FROM=$1

Perhaps this could default to `$(expr $OPT_TO - 1)`?
