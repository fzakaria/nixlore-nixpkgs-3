From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Sat, 07 Jul 2018 12:41:03 +0000
Message-ID: <42922.rc200811335@nixpkgs.nixlore.dev>
In-Reply-To: <42922.patch.5668c80b4710@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev> <42922.patch.5668c80b4710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#discussion_r200811335
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -52,8 +64,13 @@ in stdenv.mkDerivation {
> [...]
>        cp -ar ${files} $packagePath
>  
> +      # TODO Patch this somehow; tries to dlopen './libturbojpeg.so' from cwd
> +      ln -s $(readlink -e "${libjpeg_turbo.out}/lib/libturbojpeg.so") $packagePath/libturbojpeg.so
> +
>        makeWrapper $packagePath/zoom $out/bin/zoom-us \
> -        --prefix PATH : "${procps}/bin"
> +        --prefix PATH : "${makeBinPath [ pciutils procps ]}" \

Why is `pciutils` added to runtime PATH?
