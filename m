From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 16:15:52 +0000
Message-ID: <55129.rc253308372@nixpkgs.nixlore.dev>
In-Reply-To: <55129.patch.88ca6dd78a32@nixpkgs.nixlore.dev>
References: <55129@nixpkgs.nixlore.dev> <55129.patch.88ca6dd78a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129#discussion_r253308372
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -679,10 +674,7 @@ in
>  
>    gamecube-tools = callPackage ../development/tools/gamecube-tools { };
>  
> -  gams = callPackage ../tools/misc/gams {
> -    licenseFile = config.gams.licenseFile or null;
> -    optgamsFile = config.gams.optgamsFile or null;
> -  };
> +  gams = callPackage ../tools/misc/gams (config.gams or {});

temporary dependency version overrides (in our normal «update/pin old where needed/investigate» upproach) would become a bit more annoying with this style in `all-packages.nix`…
