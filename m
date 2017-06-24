From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 15:00:36 +0000
Message-ID: <26805.rc123878837@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc123874707@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc123874707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123878837
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -264,11 +264,52 @@ runHook preHook
> [...]
> +#  - The path is only included if the subpaths sharing the starting point never
> +#    go out of bounds (< -1, > 1). This is a fancy way of saying we prune as we
> +#    go.
> +#
> +# Formally:
> +#
> +#   propagated-dep(m, A, B)
> +#   propagated-dep(m, B, C)

hehe, too much copy paste
