From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add dmenu dependency
Date: Thu, 22 Mar 2018 09:45:28 +0000
Message-ID: <37492.rc176358338@nixpkgs.nixlore.dev>
In-Reply-To: <37492.patch.31914502cb4b@nixpkgs.nixlore.dev>
References: <37492@nixpkgs.nixlore.dev> <37492.patch.31914502cb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37492#discussion_r176358338
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/st/default.nix b/pkgs/applications/misc/st/default.nix
> @@ -17,11 +17,12 @@ in stdenv.mkDerivation rec {
>    configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
>    preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libX11 ncurses libXext libXft fontconfig ] ++ extraLibs;
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
> +  buildInputs = [ libX11 ncurses libXext libXft fontconfig dmenu ] ++ extraLibs;

Arf, sorry, one last thing... I think you don't need to add it in `buildInputs` since you add it in the `PATH`.
