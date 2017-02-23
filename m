From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: skip compressed man pages
Date: Thu, 23 Feb 2017 08:15:26 +0000
Message-ID: <23087.rc102658767@nixpkgs.nixlore.dev>
In-Reply-To: <23087.rc102609275@nixpkgs.nixlore.dev>
References: <23087@nixpkgs.nixlore.dev> <23087.rc102609275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087#discussion_r102658767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -6,10 +6,9 @@ compressManPages() {
> [...]
>      echo "gzipping man pages in $dir"
>  
> -    GLOBIGNORE=.:..:*.gz:*.bz2
> -
> +    # compress all uncompressed manpages
>      for f in "$dir"/share/man/*/* "$dir"/share/man/*/*/*; do
> -        if [ -f "$f" -a ! -L "$f" ]; then
> +        if [ ! "$f" =~ .(bz2|gz)$ ]  && [ -f "$f" ] && [ ! -L "$f" ]; then

Yes.
> SC2074: Can't use =~ in [ ]. Use [[..]] instead.
