From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Fri, 15 Sep 2017 06:33:52 +0000
Message-ID: <29396.rc139072984@nixpkgs.nixlore.dev>
In-Reply-To: <29396.rc139041858@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.rc139041858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r139072984
X-GitHub-Login: Ericson2314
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

Good idea!
