From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 22:40:42 +0000
Message-ID: <595036.rc4792562617@nixpkgs.nixlore.dev>
In-Reply-To: <595036.rc4789413279@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.rc4789413279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4792562617
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203224042.9STuBJ4iaLgJd5TzybZta_0Fx4KplkTMptSDWK0wd50@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    zlib
> +  ];
> +
> +  # nixpkgs installs the header we need under include/libutf8proc
> +  env.NIX_CFLAGS_COMPILE = "-I${libutf8proc}/include/libutf8proc";
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

this wasn't changed, is it actually not the default?
