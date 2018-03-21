From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Wed, 21 Mar 2018 13:46:23 +0000
Message-ID: <36992.rc176085678@nixpkgs.nixlore.dev>
In-Reply-To: <36992.patch.c323beb8bad0@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev> <36992.patch.c323beb8bad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#discussion_r176085678
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -20,18 +21,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  enableParallelBuilding = true;
> +  patches = [ ./patches/packages-osx.patch ./patches/undefined-macros.patch ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  enableParallelBuilding = true;
>  
>    buildInputs = [

`autoreconfHook` and `pkgconfig` should be in `nativeBuildInputs`
