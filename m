From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Fri, 04 Aug 2017 16:58:41 +0000
Message-ID: <27879.rc131436712@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r131436712
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -49,18 +54,17 @@ if [ "$NIX_ENFORCE_PURITY" = 1 -a -n "$NIX_STORE" \
>      params=("${rest[@]}")
>  fi
>  
> -LD=@prog@

This however would be the wrapped `ld`. Since cc will fork ld-wrapper, the old `LD=...`, assuming `LD` was already an export so it affected forked processes' environments (!), would be clobbered anyways.
