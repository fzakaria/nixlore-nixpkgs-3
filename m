From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: use latest poppler, use gtkspell2, drop `-fpermissive`
Date: Sun, 03 Nov 2019 06:52:34 +0000
Message-ID: <72491.rc341837504@nixpkgs.nixlore.dev>
In-Reply-To: <72491.rc341837059@nixpkgs.nixlore.dev>
References: <72491@nixpkgs.nixlore.dev> <72491.rc341837059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72491#discussion_r341837504
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>      librsvg # for loading icons
>  
>      python2Env perlPackages.perl
> -  ];
> +  ] ++ stdenv.lib.optional (!stdenv.isDarwin) gtkspell2;

Ah, I guess `isDarwin` is good enough.
