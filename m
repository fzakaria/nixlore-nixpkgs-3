From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: init at 2.2.0
Date: Mon, 27 Mar 2017 09:57:44 +0000
Message-ID: <24278.rc108131527@nixpkgs.nixlore.dev>
In-Reply-To: <24278.rc107993634@nixpkgs.nixlore.dev>
References: <24278@nixpkgs.nixlore.dev> <24278.rc107993634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24278#discussion_r108131527
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  checkPhase = ''
> +    ctest -R "eccodes_t_(definitions|calendar|unit_tests|md5|uerra|grib_2nd_order_numValues|julian)" -VV
> +  '';
> +
> +  meta = {
> +    homepage = "https://software.ecmwf.int/wiki/display/ECC/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ knedlsepp ];

The way you have it is generally used for multiple people. My suggestion is how I do it when I update packages and also seen this recommendation in other reviews
