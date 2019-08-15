From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Thu, 15 Aug 2019 02:30:17 +0000
Message-ID: <65247.rc314155501@nixpkgs.nixlore.dev>
In-Reply-To: <65247.rc311605410@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.rc311605410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r314155501
X-GitHub-Login: lopsided98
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

If `openjdk11` doesn't have it, and no one's complaining, then I don't think `adoptopenjdk` needs it either.
