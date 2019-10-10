From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipl: include GUI tools
Date: Thu, 10 Oct 2019 16:15:49 +0000
Message-ID: <70724.rc333612736@nixpkgs.nixlore.dev>
In-Reply-To: <70724.patch.e0d7a9690319@nixpkgs.nixlore.dev>
References: <70724@nixpkgs.nixlore.dev> <70724.patch.e0d7a9690319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70724#discussion_r333612736
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -2,15 +2,18 @@
> [...]
>  }:
>  
>  let
>    version = "8.1.4";
>    packInstall = swiplPath: pack:
>      ''${swiplPath}/bin/swipl -g "pack_install(${pack}, [package_directory(\"${swiplPath}/lib/swipl/pack\"), silent(true), interactive(false)])." -t "halt."
>      '';
> +  guiInputs = (if stdenv.isDarwin then [] else [ libXpm libX11 libXext libXft libXinerama libjpeg ]);

```suggestion
  guiInputs = lib.optionals !stdenv.isDarwin [ libXpm libX11 libXext libXft libXinerama libjpeg ];
```
