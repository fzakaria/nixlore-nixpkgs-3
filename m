From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libunity fix build
Date: Sun, 24 Mar 2019 19:08:47 +0000
Message-ID: <58050.rc268447771@nixpkgs.nixlore.dev>
In-Reply-To: <58050.rc268447562@nixpkgs.nixlore.dev>
References: <58050@nixpkgs.nixlore.dev> <58050.rc268447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58050#discussion_r268447771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunity/default.nix b/pkgs/development/libraries/libunity/default.nix
> @@ -32,17 +38,20 @@ stdenv.mkDerivation rec {
> [...]
> +  propagatedBuildInputs = [
> +    dee
> +    libdbusmenu
> +  ];
>  
> -  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +  preConfigure = ''
> +    intltoolize

Yeah it does. But It doesn't mean I can't do everything to resist that fact :smile:
