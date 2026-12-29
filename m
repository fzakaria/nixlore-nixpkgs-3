From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.utitools: fix build
Date: Tue, 29 Dec 2026 20:32:23 +0000
Message-ID: <607462.rc5090812535@nixpkgs.nixlore.dev>
In-Reply-To: <607462.patch.21e7a66c342c@nixpkgs.nixlore.dev>
References: <607462@nixpkgs.nixlore.dev> <607462.patch.21e7a66c342c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607462#discussion_r5090812535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229203223.zhOisdafK73TlOGis73b3jjjtdmRmfPWbJCgpYn_CrA@z>

> diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
> @@ -22,6 +22,11 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-mx9vcMCeDTJyWJKm0Ci9IEAPCNfx9NvPGC8cuNYnH1M=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "flit_core >=3.2,<4" "flit_core"
> +  '';
> +

```suggestion
  pythonRelaxBuildSystem = [
    "flit-core"
  ];
```
