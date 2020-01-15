From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Wed, 15 Jan 2020 08:10:54 +0000
Message-ID: <77642.rc366738696@nixpkgs.nixlore.dev>
In-Reply-To: <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366738696
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -9,14 +9,25 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://gitlab.com/hepcedar/yoda/commit/d2bbbe92912457f8a29b440cbfa0b39daf28ec34.diff";
> +      sha256 = "1x60piswpxwak61r2sdclsc8pzi1fshpkjnxlyflsa1iap77vkq8";
> +    })
> +  ];
>  
> -  buildInputs = with python2Packages; [ python numpy matplotlib makeWrapper ]
> +  nativeBuildInputs = with pythonPackages; [ cython ];
> +  buildInputs = with pythonPackages; [ python numpy matplotlib makeWrapper ]

```suggestion
  buildInputs = with python.pkgs; [ python numpy matplotlib makeWrapper ]
```
