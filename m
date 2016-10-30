From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 00:20:59 +0000
Message-ID: <19973.rc85650713@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85650713
X-GitHub-Login: NeQuissimus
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

This is what I was wondering about. If we no longer have npm, do we need `python2` here or can it be optional as well?
