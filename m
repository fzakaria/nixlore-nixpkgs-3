From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: add wrapper to set GERBIL_HOME
Date: Fri, 06 Mar 2020 15:03:47 +0000
Message-ID: <81901.rc388954071@nixpkgs.nixlore.dev>
In-Reply-To: <81901.patch.c09a763644e1@nixpkgs.nixlore.dev>
References: <81901@nixpkgs.nixlore.dev> <81901.patch.c09a763644e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81901#discussion_r388954071
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>    buildInputs_libraries = [ openssl zlib sqlite libxml2 libyaml libmysqlclient lmdb leveldb postgresql ];
>    buildInputs_staticLibraries = map makeStaticLibraries buildInputs_libraries;
>  
> -  buildInputs = [ gambit rsync bash ]
> +  buildInputs = [ gambit rsync bash makeWrapper ]

I think `makeWrapper` should go in `nativeBuildInputs`
