From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lammps
Date: Thu, 12 Mar 2020 16:16:24 +0000
Message-ID: <80614.rc391732986@nixpkgs.nixlore.dev>
In-Reply-To: <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
References: <80614@nixpkgs.nixlore.dev> <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80614#discussion_r391732986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,54 +1,63 @@
> [...]
> +    "-DBUILD_LIB=yes"
> +  ];
> +
>  in
>  stdenv.mkDerivation rec {
>    # LAMMPS has weird versioning converted to ISO 8601 format
> -  version = "stable_22Aug2018";
> +  version = "stable_7Aug2019";

I saw upstream uses these weird version schemes,. (sigh). I tend to think perhaps we should use a `2019-08-07` instead? I wonder if `nix` would even detect _this_ update as a new version..
