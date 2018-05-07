From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 18:57:00 +0000
Message-ID: <40139.rc186515492@nixpkgs.nixlore.dev>
In-Reply-To: <40139.patch.2110c0bd3009@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.patch.2110c0bd3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186515492
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/setup-hook.sh b/pkgs/development/libraries/libiconv/setup-hook.sh
> @@ -1,18 +1,6 @@
> [...]
> -        *)  echo "cc-wrapper: Error: Cannot be used with $depHostOffset-offset deps" >2;
> -            return 1 ;;
> -    esac
>  
> -    export NIX_${role}LDFLAGS+=" -liconv"
> -}
> -
> -addEnvHooks "$hostOffset" iconvLdflags

So were addEnvHooks ever needed here? I was not really sure what they were doing but it was used in many places.
