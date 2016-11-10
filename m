From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:14:06 +0000
Message-ID: <16540.rc87476365@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395137@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87476365
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -39,5 +39,6 @@ in stdenv.mkDerivation rec {
>      rmdir $out/usr
>    '';
>  
> -  buildInputs = [ cmake zlib libxml2 libpng CoreServices CoreGraphics ImageIO ];
> -}
> \ No newline at end of file
> +  buildInputs = [ cmake zlib libxml2 libpng ninja ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices CoreGraphics ImageIO ];

Well the "xcbuild.raw" builds fine. You can even make it build the wrapper but it won't be able to produce anything because of some issues with clang.
