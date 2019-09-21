From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Sat, 21 Sep 2019 13:59:46 +0000
Message-ID: <69131.rc326860975@nixpkgs.nixlore.dev>
In-Reply-To: <69131.rc326681869@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.rc326681869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326860975
X-GitHub-Login: zimbatm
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

Since we are not trying to be POSIX compatible I think it's best to always use `[[` `]]` and pretend that `[` `]` don't exist.
