From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kisslicer: init at 1.6.2
Date: Thu, 02 Nov 2017 03:53:28 +0000
Message-ID: <30595.rc148438417@nixpkgs.nixlore.dev>
In-Reply-To: <30595.rc148394847@nixpkgs.nixlore.dev>
References: <30595@nixpkgs.nixlore.dev> <30595.rc148394847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30595#discussion_r148438417
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kisslicer/default.nix b/pkgs/tools/misc/kisslicer/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    stdenv.cc.cc
> +    libX11
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  inherit version name;
> +
> +  src = fetchurl {

I've switched to it. I'm not a big fan of the behavior as I have to unpack it in order to get the SHA (though yes, there's `nix-prefetch-url -A`) but it drops the unpackphase.
