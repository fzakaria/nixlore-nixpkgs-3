From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:53:32 +0000
Message-ID: <27879.rc130964697@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130964697
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -155,23 +162,17 @@ fi
> [...]
>  
>  if [ -n "$NIX_CC_WRAPPER_EXEC_HOOK" ]; then
>      source "$NIX_CC_WRAPPER_EXEC_HOOK"
>  fi
>  
>  PATH="$path_backup"
> -exec @prog@ ${extraBefore[@]} "${params[@]}" "${extraAfter[@]}"
> +exec @prog@ "${extraBefore[@]}" "${params[@]}" "${extraAfter[@]}"

Semantics change, but the old version was a mistake. I fixed a hardening flag bug uncovered by this; hope there aren't others.

@orivej did something the same fix for ld-wrapper, and I guess it was fine there?
