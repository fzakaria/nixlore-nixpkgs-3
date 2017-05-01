From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix all plugins build
Date: Mon, 01 May 2017 16:30:19 +0000
Message-ID: <25393.rc114150356@nixpkgs.nixlore.dev>
In-Reply-To: <25393.patch.db8243566004@nixpkgs.nixlore.dev>
References: <25393@nixpkgs.nixlore.dev> <25393.patch.db8243566004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25393#discussion_r114150356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -140,11 +143,11 @@ rec {
> [...]
>    texturize = pluginDerivation {
>      name = "texturize-2.1";
> -    buildInputs = [ gimp ] ++ gimp.nativeBuildInputs;
>      src = fetchurl {
>        url = mirror://sourceforge/gimp-texturize/texturize-2.1_src.tgz;
>        sha256 = "0cdjq25g3yfxx6bzx6nid21kq659s1vl9id4wxyjs2dhcv229cg3";
>      };
> +    buildInputs = with pkgs; [ intltool perl ];

intltool belongs to nativeBuildInputs
