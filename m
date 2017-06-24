From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 10:05:16 +0000
Message-ID: <26805.rc123874707@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123874707
X-GitHub-Login: bjornfor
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

Should one of these "m"s be "n"?
