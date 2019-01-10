From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] culmus: add .otf, .pfa and .afm files
Date: Thu, 10 Jan 2019 12:14:39 +0000
Message-ID: <53638.rc246736637@nixpkgs.nixlore.dev>
In-Reply-To: <53638.patch.b3b769429d56@nixpkgs.nixlore.dev>
References: <53638@nixpkgs.nixlore.dev> <53638.patch.b3b769429d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53638#discussion_r246736637
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/culmus/default.nix b/pkgs/data/fonts/culmus/default.nix
> @@ -3,17 +3,24 @@
> [...]
> +    mkdir -p $out/share/fonts/{truetype,type1}
> +    cp -v *.pfa $out/share/fonts/type1/
> +    cp -v *.afm $out/share/fonts/type1/
> +    cp -v fonts.scale-type1 $out/share/fonts/type1/fonts.scale
>      cp -v *.ttf $out/share/fonts/truetype/
> +    cp -v *.otf $out/share/fonts/truetype/
> +    cp -v fonts.scale-ttf $out/share/fonts/truetype/fonts.scale
> +    mkdir -p $out/etc/fonts/conf.d

In NixOS the etc dir of package has no effect. Is this really needed?
