From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cura: 4.0.0 -> 4.1.0
Date: Sat, 01 Jun 2019 10:57:15 +0000
Message-ID: <62374.rc289601086@nixpkgs.nixlore.dev>
In-Reply-To: <62374.rc289598891@nixpkgs.nixlore.dev>
References: <62374@nixpkgs.nixlore.dev> <62374.rc289598891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62374#discussion_r289601086
X-GitHub-Login: abbradar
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

I don't think there is a better way short of patching CMake's `FindPython`, and even that is questionable because it uses standard Python's `sysconfig` to get these paths and some packages may (rightfully) expect `SITELIB` to be Python's core site-packages. The root of the problem is that Python on FHS systems has only one true `site-packages` and everything expects that.
