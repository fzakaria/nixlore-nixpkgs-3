From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 19:51:18 +0000
Message-ID: <47244.rc219709353@nixpkgs.nixlore.dev>
In-Reply-To: <47244.rc219709282@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev> <47244.rc219709282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#discussion_r219709353
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -211,7 +211,7 @@ isELF() {
>      exec {fd}< "$fn"
>      read -r -n 4 -u "$fd" magic
>      exec {fd}<&-
> -    if [[ "$magic" =~ ELF ]]; then return 0; else return 1; fi
> +    if [ "$magic" = 'ELF' ]; then return 0; else return 1; fi

Hm, I'll probably change this to `$'\177ELF`.
