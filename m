From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Mon, 27 Aug 2018 07:50:32 +0000
Message-ID: <45657.rc212892908@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835443@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212892908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig cmake patchelf bzip2 ];
> +  nativeBuildInputs = [ makeWrapper pkgconfig cmake patchelf bzip2 ];
>  
>    # we dont want blank screen by defaut
>    postInstall = ''
> +    # copy a better configuration for nixos desktop
> +    cp "${./navit.xml}" $out/share/navit/

see above
