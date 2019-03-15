From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: patch out timestamp-based impurities
Date: Fri, 15 Mar 2019 12:17:56 +0000
Message-ID: <57552.rc265957395@nixpkgs.nixlore.dev>
In-Reply-To: <57552.rc265904111@nixpkgs.nixlore.dev>
References: <57552@nixpkgs.nixlore.dev> <57552.rc265904111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57552#discussion_r265957395
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
> @@ -17,6 +17,13 @@ stdenv.mkDerivation {
> [...]
>      cd nspr
> +
> +    # Avoid timestamp-based impurities
> +    find . -name Makefile.in -print0 | \
> +      xargs -0I '{}' \
> +        sed -i '{}' \
> +          -e "s/shell date /shell date -d '@0' /" \
> +          -e "s/^SH_NOW = .*$/SH_NOW = 0/"

Indeed! I've changed the patch and sent it upstream, though it's still waiting for moderator approval over there.
