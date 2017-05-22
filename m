From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 15:13:33 +0000
Message-ID: <25990.rc117771153@nixpkgs.nixlore.dev>
In-Reply-To: <25990.patch.2ff56a1b8fbe@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev> <25990.patch.2ff56a1b8fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#discussion_r117771153
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grib-api/default.nix b/pkgs/development/libraries/grib-api/default.nix
> @@ -43,6 +47,11 @@ stdenv.mkDerivation rec{
>      ctest -R "t_definitions|t_calendar|t_unit_tests" -VV
>    '';
>  
> +  postFixup = stdenv.lib.optionalString enablePython ''
> +    moveToOutput lib/${pythonPackages.python.libPrefix} "$py"

I think you can use `moveToOutput ${python.sitePackages} "$py"`
