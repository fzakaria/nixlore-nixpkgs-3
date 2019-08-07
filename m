From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Wed, 07 Aug 2019 15:04:47 +0000
Message-ID: <65247.rc311605592@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.b4480b798d99@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.b4480b798d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r311605592
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
> @@ -87,32 +57,16 @@ let result = stdenv.mkDerivation rec {
> [...]
> -    find $out -type f -perm -0100 \
> -        -exec patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        --set-rpath "$rpath" {} \;
> -
> -    find $out -name "*.so" -exec patchelf --set-rpath "$rpath" {} \;
> -  '';
> -
> -  rpath = stdenv.lib.strings.makeLibraryPath libraries;

Why is that not needed anymore?
