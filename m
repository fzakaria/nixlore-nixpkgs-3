From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:21:52 +0000
Message-ID: <26805.rc159116561@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116561
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -300,11 +300,83 @@ runHook preHook
> [...]
> -    local var="$1"; shift
> -    local propagatedBuildInputsFiles=("$@")
> +    local -r pkg="$1"
> +    local -ri hostOffset="$2"
> +    local -ri targetOffset="$3"
> +
> +    # Sanity check
> +    (( "$hostOffset" <= "$targetOffset" )) || exit -1

Perhaps an error message would be helpful here?
