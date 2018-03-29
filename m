From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 08:26:01 +0000
Message-ID: <38022.rc177984627@nixpkgs.nixlore.dev>
In-Reply-To: <38022.patch.f43d3bd9d67d@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.patch.f43d3bd9d67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177984627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10065,6 +10065,27 @@ in {
>      };
>    };
>  
> +  OWSLib = buildPythonPackage rec {
> +    pname = "OWSLib";
> +    version = "0.16.0";
> +    name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
