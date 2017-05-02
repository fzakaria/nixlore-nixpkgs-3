From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cffi: 1.9.1 -> 1.10.0
Date: Tue, 02 May 2017 05:21:41 +0000
Message-ID: <25410.rc114250045@nixpkgs.nixlore.dev>
In-Reply-To: <25410.patch.9daba363cf22@nixpkgs.nixlore.dev>
References: <25410@nixpkgs.nixlore.dev> <25410.patch.9daba363cf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25410#discussion_r114250045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5035,31 +5035,8 @@ in {
> [...]
> -    meta = {
> -      maintainers = with maintainers; [ domenkozar ];
> -      homepage = https://cffi.readthedocs.org/;
> -      license = with licenses; [ mit ];
> -      description = "Foreign Function Interface for Python calling C code";
> -    };
> +  cffi = callPackage ../development/python-modules/cffi {
> +    inherit (pkgs) fetchurl libffi;

I think callPackage fills those in automatically.
