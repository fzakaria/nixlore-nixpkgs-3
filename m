From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] apvlv: add .desktop file
Date: Mon, 15 Oct 2018 09:01:41 +0000
Message-ID: <48095.rc225087817@nixpkgs.nixlore.dev>
In-Reply-To: <48095.rc225084776@nixpkgs.nixlore.dev>
References: <48095@nixpkgs.nixlore.dev> <48095.rc225084776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48095#discussion_r225087817
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
> @@ -52,6 +52,11 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/share/doc/apvlv/
>      cp ../Startup.pdf $out/share/doc/apvlv/Startup.pdf
>      cp ../main_menubar.glade $out/share/doc/apvlv/main_menubar.glade
> +  ''
> +  + stdenv.lib.optionalString (!stdenv.isDarwin) ''
> +    # copy and patch the original apvlv.desktop file

I pushed an update with a more elegant "install -D"
