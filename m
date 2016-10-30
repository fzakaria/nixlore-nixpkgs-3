From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 17:54:42 +0000
Message-ID: <19973.rc85665066@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85665066
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -1,67 +1,65 @@
> [...]
>  
> -  deps = {
> -    inherit openssl zlib libuv;
> -  } // (stdenv.lib.optionalAttrs (!stdenv.isDarwin) {
> -    inherit http-parser;
> -  });
> +  inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
> +  inherit (stdenv.lib) optionals optionalAttrs concatMap maintainers licenses platforms;

There are still a bunch of references to those functions using `stdenv.lib`
