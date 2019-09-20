From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 15:25:20 +0000
Message-ID: <69131.rc326681869@nixpkgs.nixlore.dev>
In-Reply-To: <69131.patch.26547013a51f@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.patch.26547013a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326681869
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
> @@ -24,7 +24,8 @@ bintoolsWrapper_addLDVars () {
>          # Python and Haskell packages often only have directories like $out/lib/ghc-8.4.3/ or
>          # $out/lib/python3.6/, so having them in LDFLAGS just makes the linker search unnecessary
>          # directories and bloats the size of the environment variable space.
> -        if [[ -n "$(echo $1/lib/lib*)" ]]; then
> +        local -a glob=( $1/lib/lib* )
> +        if [ "${#glob[*]}" -gt 0 ]; then

Why go to single `[[`?
