From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 19:01:57 +0000
Message-ID: <40139.rc186516947@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc186515492@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc186515492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186516947
X-GitHub-Login: Ericson2314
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

Nope! and env hook does something *per dependency*. It's a way to accumulate a bunch of things which are for-eached at the end. Basically, If your hook doesn't use `$1`, it shouldn't be an env hook.
