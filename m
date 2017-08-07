From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Fix adding directories to rpath
Date: Mon, 07 Aug 2017 17:25:59 +0000
Message-ID: <28012.rc131714554@nixpkgs.nixlore.dev>
In-Reply-To: <28012.rc131697091@nixpkgs.nixlore.dev>
References: <28012@nixpkgs.nixlore.dev> <28012.rc131697091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28012#discussion_r131714554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -129,7 +129,7 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ]; then
>              # copied to $out/lib.  If not, we're screwed.
>              continue
>          fi
> -        for path in "$dir"/lib*.so; do
> +        for path in "$dir"/*; do

Also, it occurred to me that `*` is probably faster anyways.
