From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 06 Sep 2017 01:15:56 +0000
Message-ID: <26805.rc137152036@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r137152036
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binutils-wrapper/setup-hook.sh b/pkgs/build-support/binutils-wrapper/setup-hook.sh
> @@ -20,15 +28,26 @@ binutilsWrapper_addLDVars () {
> [...]
> -    export NIX_BINUTILS_WRAPPER_@infixSalt@_TARGET_BUILD=1
> -    role="BUILD_"
> -else
> -    export NIX_BINUTILS_WRAPPER_@infixSalt@_TARGET_HOST=1
> -    role=""
> -fi
> +case $targetOffset in
> +    -1)

Why are these things some random numbers?
