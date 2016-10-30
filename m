From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 07:32:43 +0000
Message-ID: <19973.rc85654458@nixpkgs.nixlore.dev>
In-Reply-To: <19973.rc85650713@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.rc85650713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85654458
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -1,67 +1,68 @@
> [...]
> +in
>  
> -  inherit version src preBuild;
> +  rec {
>  
> -  name = "nodejs-${version}";
> +    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
> +    ++ [ python2 which zlib libuv openssl ]

That was just me screwing up - I am adding `python2` conditionally just below
