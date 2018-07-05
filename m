From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build to use compatible boost version
Date: Thu, 05 Jul 2018 06:18:24 +0000
Message-ID: <42383.rc200242318@nixpkgs.nixlore.dev>
In-Reply-To: <42383.rc200235688@nixpkgs.nixlore.dev>
References: <42383@nixpkgs.nixlore.dev> <42383.rc200235688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42383#discussion_r200242318
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17979,7 +17979,9 @@ with pkgs;
>  
>    rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 { };
>  
> -  rstudio = libsForQt5.callPackage ../applications/editors/rstudio { };
> +  rstudio = libsForQt5.callPackage ../applications/editors/rstudio {
> +    boost = boost166;
> +  };

Thanks, much clearer.
