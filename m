From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Tue, 13 Aug 2019 09:57:29 +0000
Message-ID: <53734.rc313313318@nixpkgs.nixlore.dev>
In-Reply-To: <53734.patch.6db22bca4b39@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.patch.6db22bca4b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r313313318
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9684,7 +9684,9 @@ in
>      gconf = pkgs.gnome2.GConf;
>    };
>  
> -  noweb = callPackage ../development/tools/literate-programming/noweb { };
> +  noweb = noweb_icon;
> +  noweb_awk = noweb_icon.override { icon-lang = null; };
> +  noweb_icon = callPackage ../development/tools/literate-programming/noweb { };

Since noweb is rather a niche package, I would drop the `noweb_awk` package and only expose `noweb` with the `icon-lang` attribute set by default.
