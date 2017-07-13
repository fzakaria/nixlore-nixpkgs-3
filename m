From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 19:38:31 +0000
Message-ID: <27336.rc127311659@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127310751@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127310751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127311659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -765,10 +792,17 @@ installPhase() {
> [...]
> +
> +    # shellcheck disable=SC2086
> +    local flagsArray=( $installTargets \
>          $makeFlags "${makeFlagsArray[@]}" \
> -        $installFlags "${installFlagsArray[@]}"
> +        $installFlags "${installFlagsArray[@]}")
> +
> +    printf 'install flags:'

@dezgeg it hash to be:

1. print the name of the flags
2. repeat the format string (*un*quoted space + quoted arg) for each argument
3. close the line

printf repeats the format string until all the args are gone, so it is essential the repeated format string contain one a single substitution.
