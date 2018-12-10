From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 10 Dec 2018 09:56:39 +0000
Message-ID: <40139.rc240145372@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc240144978@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc240144978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r240145372
X-GitHub-Login: Profpatsch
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

Maybe it was slow before, but `eval`ing is a strong contender. This line should have a comment why it is necessary.
