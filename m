From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Fri, 15 Jun 2018 06:35:34 +0000
Message-ID: <41935.rc195643796@nixpkgs.nixlore.dev>
In-Reply-To: <41935.patch.7ba86ce7481e@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev> <41935.patch.7ba86ce7481e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#discussion_r195643796
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -164,6 +169,11 @@ _multioutDevs() {
>      done
>  }
>  
> +_multioutStatic() {
> +    if [ "$outputs" = "out" ] || [ -z "${moveToStatic-1}" ]; then return; fi;
> +    find lib -name "*.a" -exec moveToOutput "{}" "${!outputStatic}"

`moveToOutput` is not a program, it can't be `exec`'ed.
