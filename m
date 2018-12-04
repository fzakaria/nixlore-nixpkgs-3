From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 04 Dec 2018 16:14:58 +0000
Message-ID: <51510.rc238731003@nixpkgs.nixlore.dev>
In-Reply-To: <51510.rc238711129@nixpkgs.nixlore.dev>
References: <51510@nixpkgs.nixlore.dev> <51510.rc238711129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51510#discussion_r238731003
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -137,6 +137,15 @@ source @out@/nix-support/add-hardening.sh
>  extraAfter=($NIX_@infixSalt@_CFLAGS_COMPILE)
>  extraBefore=(${hardeningCFlags[@]+"${hardeningCFlags[@]}"})
>  
> +# When enforcing purity, pretend gcc can't find the current date and
> +# time
> +if [[ "${NIX_ENFORCE_PURITY:-}" = 1 ]]; then
> +    extraAfter=(-D__DATE__=\"???-??-????\"

I suppose since the `SOURCE_DATE_EPOCH` is only supported for gcc >=7.x, but not so for earlier versions, and so I have to modify it to be enabled only for early gcc's.
