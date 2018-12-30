From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Sun, 30 Dec 2018 03:49:53 +0000
Message-ID: <40139.rc244523566@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc240144978@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc240144978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r244523566
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -685,39 +672,72 @@ substitute() {
> [...]
> -                echo "substitute(): ERROR: Invalid command line argument: $1" >&2
> +                echo "substituteStream(): ERROR: Invalid command line argument: $1" >&2
>                  return 1
>                  ;;
>          esac
>  
> -        content="${content//"$pattern"/$replacement}"
> +        eval "$var"'=${'"$var"'//"$pattern"/"$replacement"}'

Was this resolved? Does this still have a performance problem? (If so, is there a known way to reproduce it?)
