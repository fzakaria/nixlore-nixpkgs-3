From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:46:35 +0000
Message-ID: <27879.rc130962666@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130962666
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -1,45 +1,51 @@
> [...]
> +# shellcheck disable=SC2157
>  if [ -n "@coreutils_bin@" ]; then
>      addToSearchPath _PATH @coreutils_bin@/bin
>  fi
>  
> -if [ -z "$crossConfig" ]; then
> -  ENV_PREFIX=""
> +# shellcheck disable=SC2157

This was the same one as above---eager copy paste---and unneeded.
