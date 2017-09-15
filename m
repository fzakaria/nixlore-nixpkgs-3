From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Fri, 15 Sep 2017 00:30:35 +0000
Message-ID: <29396.rc139041858@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.8e557ed2c58e@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.8e557ed2c58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r139041858
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -63,6 +63,21 @@ fi
>  
>  extraAfter+=($NIX_@infixSalt@_LDFLAGS_AFTER)
>  
> +# Choose 32-bit dynamic linker if needed
> +if [ -e @out@/nix-support/dynamic-linker-m32 ]; then
> +    prev=
> +    for p in ${params+"${params[@]}"}; do

It was determined to be valuable not to iterate over params more times than necessary. Could you merge this loop into the next one? (It has already merged two cases, `[ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ]` and `[ "$NIX_@infixSalt@_SET_BUILD_ID" = 1 ]`.)
