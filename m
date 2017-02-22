From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: skip compressed man pages
Date: Wed, 22 Feb 2017 23:08:24 +0000
Message-ID: <23087.rc102599037@nixpkgs.nixlore.dev>
In-Reply-To: <23087.patch.6d495d97d4d8@nixpkgs.nixlore.dev>
References: <23087@nixpkgs.nixlore.dev> <23087.patch.6d495d97d4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087#discussion_r102599037
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -6,10 +6,13 @@ compressManPages() {
> [...]
>      echo "gzipping man pages in $dir"
>  
> -    GLOBIGNORE=.:..:*.gz:*.bz2
> -
> +    # compress all uncompressed manpages
>      for f in "$dir"/share/man/*/* "$dir"/share/man/*/*/*; do
> -        if [ -f "$f" -a ! -L "$f" ]; then
> +        if [ "${f: -3}" != ".gz" \

Why not use `=~` here? It feels awkward to have to mention the length of the right string to strip off that component on the left
