From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 24 Oct 2019 16:18:05 +0000
Message-ID: <71052.rc338668157@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc338635592@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc338635592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r338668157
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/imwheel/default.nix b/pkgs/tools/X11/imwheel/default.nix
> @@ -10,10 +10,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libX11 libXext libXi libXmu libXt libXtst ];
>  
> -  postPatch = ''
> -    substituteInPlace Makefile.in --replace "ETCDIR = " "ETCDIR = $out"
> -    substituteInPlace util.c --replace "/etc/X11/imwheel" "$out/etc/X11/imwheel"
> -  '';
> +  installFlags = ["sysconfdir=/etc" "ETCDIR=/etc" ];

Also, I checked the source for that patched entry and it's
```
	char fname[2][1024]={"","/etc/X11/imwheel/imwheelrc"}, line[1024], *p, *q, winid[1024];
```

So it's already hardcoded, so disregard my point about "compiled" as there's no substitution going on here.
However this is still needed so it can read the config from the dir `/etc/X11/imwheel/imwheelrc`
