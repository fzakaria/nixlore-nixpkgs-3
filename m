From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: skip compressed man pages
Date: Wed, 22 Feb 2017 20:43:23 +0000
Message-ID: <23087.rc102567291@nixpkgs.nixlore.dev>
In-Reply-To: <23087.patch.6d495d97d4d8@nixpkgs.nixlore.dev>
References: <23087@nixpkgs.nixlore.dev> <23087.patch.6d495d97d4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087#discussion_r102567291
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -18,11 +21,16 @@ compressManPages() {
>          fi
>      done
>  
> +    # replace symlinks with uncompressed manpages
>      for f in "$dir"/share/man/*/* "$dir"/share/man/*/*/*; do
> -        if [ -L "$f" -a -f `readlink -f "$f"`.gz ]; then
> -            ln -sf `readlink "$f"`.gz "$f".gz && rm "$f"

I wonder why the last `&&` is needed. Are build hooks not executed with `set -e` anyway?
