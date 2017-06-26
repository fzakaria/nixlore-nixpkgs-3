From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:25:52 +0000
Message-ID: <26805.rc124069461@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124069461
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -155,7 +155,7 @@ fi
>  
>  # Only add --build-id if this is a final link. FIXME: should build gcc
>  # with --enable-linker-build-id instead?
> -if [ "$NIX_SET_BUILD_ID" = 1 ]; then
> +if [ "$NIX_@infixSalt@_SET_BUILD_ID" = 1 ]; then
>      for p in "${params[@]}"; do
>          if [ "$p" = "-r" -o "$p" = "--relocatable" -o "$p" = "-i" ]; then

Get rid of the repeated useless quoting. `[ "$p" = --relocatable ] ` also works (do not change the condition)
