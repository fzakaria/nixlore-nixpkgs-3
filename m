From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: use latest poppler, use gtkspell2, drop `-fpermissive`
Date: Sun, 03 Nov 2019 06:38:44 +0000
Message-ID: <72491.rc341837059@nixpkgs.nixlore.dev>
In-Reply-To: <72491.patch.ba0a68c45b7b@nixpkgs.nixlore.dev>
References: <72491@nixpkgs.nixlore.dev> <72491.patch.ba0a68c45b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72491#discussion_r341837059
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

Looking at ofBorg complaints, I think this check doesn't work as expected (and `stdenv.isLinux` is probably a better condition)
