From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 24 Oct 2019 16:15:00 +0000
Message-ID: <71052.rc338666675@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc338635592@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc338635592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r338666675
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

I believe you should do this
```
  makeFlags = [
    "sysconfdir=/etc"
    "ETCDIR=/etc"
  ];

  installFlags = [
    "sysconfdir=${placeholder "out"}/etc"
    "ETCDIR=${placeholder "out"}/etc"
  ];
```

So when things are compiled, I hope they get that value because of the `makeFlags`.
But for installation they still end up in `$out`. With this it fails with a permission denied error, which is weird because it really should fail the build entirely (since a step in the phase failed...).
