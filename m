From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: 20170731-2245 -> 20190517-2245; add myself as maintainer
Date: Sun, 19 May 2019 08:20:13 +0000
Message-ID: <61683.rc285368809@nixpkgs.nixlore.dev>
In-Reply-To: <61683.patch.fd87a294537e@nixpkgs.nixlore.dev>
References: <61683@nixpkgs.nixlore.dev> <61683.patch.fd87a294537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61683#discussion_r285368809
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -1,36 +1,37 @@
> [...]
>  
>    configureFlags = [ "--enable-shared" ]
> -    ++ stdenv.lib.optional (!stdenv.isi686) "--enable-pic"
> -    ++ stdenv.lib.optional (enable10bit) "--bit-depth=10";
> +    ++ stdenv.lib.optional (!stdenv.isi686) "--enable-pic";
>  
> -  buildInputs = [ yasm ];
> +  buildInputs = [ nasm ];

Needed only at build time so it should be `nativeBuildInputs`
