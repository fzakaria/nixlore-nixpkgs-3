From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: 4.10.2.2614 -> 202003021730
Date: Tue, 08 Dec 2020 04:03:42 +0000
Message-ID: <86741.rc538017708@nixpkgs.nixlore.dev>
In-Reply-To: <86741.patch.53b3cd86caaa@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev> <86741.patch.53b3cd86caaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741#discussion_r538017708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,55 @@
> [...]
> +    libuuid
> +    xorg.libX11
> +  ];
>  
> -  configurePhase = ''
> -    unix/cmake/configure --prefix=$out --enable-mpg-{mmx,pthreads}
> +  buildPhase = ''
> +   find . -type f -exec sed -i -e 's/\/usr\/bin\/env/${lib.escape ["/"] coreutils.outPath}\/bin\/env/g' {} \;

```suggestion
   find . -type f -exec sed -i -e 's/\/usr\/bin\/env/${stdenv.lib.escape ["/"] coreutils.outPath}\/bin\/env/g' {} \;
```
