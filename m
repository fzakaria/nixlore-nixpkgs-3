From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 19 Dec 2018 06:35:08 +0000
Message-ID: <52493.rc242803742@nixpkgs.nixlore.dev>
In-Reply-To: <52493.rc242796223@nixpkgs.nixlore.dev>
References: <52493@nixpkgs.nixlore.dev> <52493.rc242796223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52493#discussion_r242803742
X-GitHub-Login: stephengroat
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

@endgame everything you said seems correct. i'm not sure now to track what packages currently use `freetype-config` other than testings all dependencies without including the binary and seeing what breaks
