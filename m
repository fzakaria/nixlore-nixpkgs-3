From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Wed, 02 Jan 2019 16:15:13 +0000
Message-ID: <40139.rc244779145@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc240144978@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc240144978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r244779145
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

To reproduce it, try changing something in `pkgs/development/tools/build-managers/bazel/default.nix` and then run `nix-build -A bazel /path/to/nixpkgs`.

You should see that the substitution of every file takes like half a second, which is a lot for a simple text substitution.

See also https://github.com/NixOS/nixpkgs/pull/35304#issuecomment-445550010, cc @mboes
