From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localtime: use upstream unit, fix polkit rules
Date: Tue, 18 Jun 2019 22:05:18 +0000
Message-ID: <63204.rc295048523@nixpkgs.nixlore.dev>
In-Reply-To: <63204.patch.0073c1fb0b4d@nixpkgs.nixlore.dev>
References: <63204@nixpkgs.nixlore.dev> <63204.patch.0073c1fb0b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63204#discussion_r295048523
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/localtime/default.nix b/pkgs/tools/system/localtime/default.nix
> @@ -11,18 +11,17 @@ buildGoPackage rec {
>    };
>    goPackagePath = "github.com/Stebalien/localtime";
>  
> -  buildInputs = [ systemd polkit m4 ];
> +  buildInputs = [ m4 ];
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out)" "BINDIR=$(bin)/bin" ];

```suggestion
  makeFlags = [ 
    "PREFIX=${placeholder ''out''}"
    "BINDIR=${placeholder ''bin''}/bin"
  ];
```
