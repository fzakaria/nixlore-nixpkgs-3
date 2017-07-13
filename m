From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 19:34:00 +0000
Message-ID: <27336.rc127310751@nixpkgs.nixlore.dev>
In-Reply-To: <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127310751
X-GitHub-Login: dezgeg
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

Why is this multiple commands?
