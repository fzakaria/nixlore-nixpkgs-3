From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Wed, 07 Aug 2019 15:04:24 +0000
Message-ID: <65247.rc311605410@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.b4480b798d99@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.b4480b798d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r311605410
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
> @@ -74,10 +47,7 @@ let result = stdenv.mkDerivation rec {
>  
>      # Remove embedded freetype to avoid problems like
>      # https://github.com/NixOS/nixpkgs/issues/57733
> -    rm $out/lib/libfreetype.so
> -
> -    # for backward compatibility
> -    ln -s $out $out/jre

Do we not need this backwards compatibility any more?
