From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fio: 3.5 -> 3.6, enable on darwin
Date: Wed, 25 Apr 2018 04:21:51 +0000
Message-ID: <39452.rc183939786@nixpkgs.nixlore.dev>
In-Reply-To: <39452.rc183939700@nixpkgs.nixlore.dev>
References: <39452@nixpkgs.nixlore.dev> <39452.rc183939700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39452#discussion_r183939786
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fio/default.nix b/pkgs/tools/system/fio/default.nix
> @@ -15,11 +15,13 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ libaio python zlib ];
> +  buildInputs = [ python zlib ]
> +    ++ stdenv.lib.optional (!stdenv.isDarwin) libaio;
>  
>    enableParallelBuilding = true;
>  
>    postPatch = ''
> +    substituteInPlace Makefile --replace "ifeq (\$(CONFIG_TARGET_OS), Darwin)" "ifeq (0,1)"

https://github.com/axboe/fio/blob/master/Makefile#L315
