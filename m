From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:45:48 +0000
Message-ID: <27879.rc130962466@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130962466
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -69,7 +73,7 @@ relocatable=
>  # Find all -L... switches for rpath, and relocatable flags for build id.
>  if [ "$NIX_DONT_SET_RPATH" != 1 ] || [ "$NIX_SET_BUILD_ID" = 1 ]; then
>      prev=
> -    for p in "${params[@]}" "${extra[@]}"; do
> +    for p in "${extraBefore[@]}" "${params[@]}" "${extraAfter[@]}"; do

I think not including `extraBefore` here was an oversight of whoever added it originally. Note that the debugging code below originally also skipped it.
