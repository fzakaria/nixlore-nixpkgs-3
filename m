From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 04 Aug 2017 00:14:34 +0000
Message-ID: <27672.rc131288507@nixpkgs.nixlore.dev>
In-Reply-To: <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev> <27672.patch.2493454e13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#discussion_r131288507
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -71,26 +78,27 @@ if [ "$nonFlagArgs" = 0 ]; then
> [...]
> -        p2=${params[$((n+1))]}
> +        p2=${params[n+1]}
>          if [ "${p:0:3}" = -L/ ] && badPath "${p:2}"; then
> -            skip $p
> +            skip "${p:2}"
>          elif [ "$p" = -L ] && badPath "$p2"; then
> -            n=$((n + 1)); skip $p2
> +            n+=1; skip "$p2"

same "are you sure?"
