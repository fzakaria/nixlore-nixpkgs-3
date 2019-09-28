From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sat, 28 Sep 2019 21:05:48 +0000
Message-ID: <68608.rc329327148@nixpkgs.nixlore.dev>
In-Reply-To: <68608.patch.b748da63b831@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.patch.b748da63b831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r329327148
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/yelp-xsl/default.nix b/pkgs/desktops/gnome-3/core/yelp-xsl/default.nix
> @@ -10,14 +17,22 @@ stdenv.mkDerivation rec {
> [...]
>    doCheck = true;
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ intltool itstool libxml2 libxslt ];
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = "yelp-xsl";
> +      attrPath = "gnome3.yelp-xsl";

pname?
