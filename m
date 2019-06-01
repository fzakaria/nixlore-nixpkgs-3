From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cura: 4.0.0 -> 4.1.0
Date: Sat, 01 Jun 2019 09:23:37 +0000
Message-ID: <62374.rc289598891@nixpkgs.nixlore.dev>
In-Reply-To: <62374.patch.bb9cb2311ce3@nixpkgs.nixlore.dev>
References: <62374@nixpkgs.nixlore.dev> <62374.patch.bb9cb2311ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62374#discussion_r289598891
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
> @@ -20,8 +20,7 @@ buildPythonPackage rec {
>    buildInputs = [ protobuf ];
>  
>    postPatch = ''
> -    # To workaround buggy SIP detection which overrides PYTHONPATH
> -    sed -i '/SET(ENV{PYTHONPATH}/d' cmake/FindSIP.cmake
> +    sed -i 's#''${Python3_SITELIB}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake

@FRidh Do you know the proper way to get the python site-packages directory in cmake?
