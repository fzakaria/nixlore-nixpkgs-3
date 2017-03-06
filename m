From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Mon, 06 Mar 2017 22:33:35 +0000
Message-ID: <23560.rc104541812@nixpkgs.nixlore.dev>
In-Reply-To: <23560.rc104541171@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev> <23560.rc104541171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#discussion_r104541812
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/precision-strike/builder.sh b/pkgs/build-support/precision-strike/builder.sh
> @@ -0,0 +1,28 @@
> [...]
> +while getopts t: o; do
> +    case "\$o" in
> +        t) storeId=\$(echo "\$OPTARG" | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")
> +           if [ -z "\$storeId" ]; then
> +               echo "-t argument must be a Nix store path"
> +               exit 1
> +           fi
> +           targets+=("$storeId")

Good call, fixed.
