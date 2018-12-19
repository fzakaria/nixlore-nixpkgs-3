From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 19 Dec 2018 05:40:41 +0000
Message-ID: <52493.rc242796223@nixpkgs.nixlore.dev>
In-Reply-To: <52493.patch.147d1f726ae0@nixpkgs.nixlore.dev>
References: <52493@nixpkgs.nixlore.dev> <52493.patch.147d1f726ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52493#discussion_r242796223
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

It looks like freetype's build system is also installing a pkg-config file, and I assume that if `freetype-config` is going away, downstream packages should be checking for freetype via pkg-config? How many packages in nixpkgs currently depend on `freetype-config`? Should there be issues created to track or fix those, or a comment here so we know when to remove this flag?
