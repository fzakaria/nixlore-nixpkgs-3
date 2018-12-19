From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 19 Dec 2018 10:20:38 +0000
Message-ID: <52493.rc242861647@nixpkgs.nixlore.dev>
In-Reply-To: <52493.rc242796223@nixpkgs.nixlore.dev>
References: <52493@nixpkgs.nixlore.dev> <52493.rc242796223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52493#discussion_r242861647
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -49,7 +49,7 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  configureFlags = [ "--disable-static" "--bindir=$(dev)/bin" ];
> +  configureFlags = [ "--disable-static" "--bindir=$(dev)/bin" "--enable-freetype-config" ];

Maybe make a branch that's the version bump with no configure argument, and get someone to point hydra at it? I don't know who the correct person is, so I'm going to take a stab and ping @grahamc since ofborg has his name on things.

@grahamc hopefully you can add the right people and then unsub yourself. If my guess was wildly out-of-line, then I'm sorry.
