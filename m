From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: guix: init at 0.15.0
Date: Mon, 09 Jul 2018 10:32:45 +0000
Message-ID: <43221.rc200955262@nixpkgs.nixlore.dev>
In-Reply-To: <43221.patch.997c0add4025@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev> <43221.patch.997c0add4025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221#discussion_r200955262
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/setup-hook-2.2.sh b/pkgs/development/interpreters/guile/setup-hook-2.2.sh
> @@ -1,12 +1,13 @@
> [...]
> +    local ver=2.2
> +    if [[ -d "$1/share/guile/site/$ver" ]]; then
> +        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site/$ver"
> +    elif [[ -d "$1/share/guile/site" ]]; then
> +        addToSearchPath GUILE_LOAD_PATH "$1/share/guile/site"
> +    fi
> +
> +    if [[ -d "$1/lib/guile/2.0/site-ccache" ]]; then

Typo: `2.0` -> `$ver`
