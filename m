From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sun, 28 May 2017 04:15:33 +0000
Message-ID: <26144.rc118832736@nixpkgs.nixlore.dev>
In-Reply-To: <26144.patch.b4ef3b0a8161@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev> <26144.patch.b4ef3b0a8161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#discussion_r118832736
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qwt/6_qt4.nix b/pkgs/development/libraries/qwt/6_qt4.nix
> @@ -8,7 +8,10 @@ stdenv.mkDerivation rec {
>      sha256 = "031x4hz1jpbirv9k35rqb52bb9mf2w7qav89qv1yfw1r3n6z221b";
>    };
>  
> -  buildInputs = [ qt4 ];
> +  buildInputs = [ 
> +    qt4 
> +  ] ++ stdenv.lib.optional stdenv.isDarwin [ AGL ];

Need to change this to `stdenv.lib.optionals` which returns a list given a list
