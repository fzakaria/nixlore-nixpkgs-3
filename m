From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Pass shellcheck and other cleanups
Date: Wed, 02 Aug 2017 18:49:48 +0000
Message-ID: <27879.rc130963501@nixpkgs.nixlore.dev>
In-Reply-To: <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
References: <27879@nixpkgs.nixlore.dev> <27879.patch.6463fd3d7e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27879#discussion_r130963501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -1,26 +1,41 @@
> [...]
>          fortify)
>            if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling fortify >&2; fi
>            hardeningCFlags+=('-O2' '-D_FORTIFY_SOURCE=2')
>            ;;
>          stackprotector)
>            if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling stackprotector >&2; fi
> -          hardeningCFlags+=('-fstack-protector-strong' '--param ssp-buffer-size=4')
> +          hardeningCFlags+=('-fstack-protector-strong' '--param' 'ssp-buffer-size=4')

N.B. bugs like this weren't being caught because extra word splitting on arrays.
