From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makewrapper: use case statement, fail on bad args
Date: Thu, 27 Apr 2017 12:44:40 +0000
Message-ID: <19061.rc113685418@nixpkgs.nixlore.dev>
In-Reply-To: <19061.patch.af838bac536f@nixpkgs.nixlore.dev>
References: <19061@nixpkgs.nixlore.dev> <19061.patch.af838bac536f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19061#discussion_r113685418
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -43,19 +45,20 @@ makeWrapper() {
> [...]
>                  echo "export $varName=\$$varName\${$varName:+$separator}$value" >> $wrapper
>              done
> -        fi
> +            ;;
>  
> -        if test "$p" = "--suffix-contents" -o "$p" = "--prefix-contents"; then
> +          "--suffix-contents") ;& # fallthrough
> +          "--prefix-contents")

not ideal but instead of using the fallthrough how about using `--*-contents` as the pattern? the test case below could be expanded to handle non-matching keys.
