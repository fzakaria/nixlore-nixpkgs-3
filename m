From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: fix output and cmake
Date: Mon, 06 Jan 2020 19:10:51 +0000
Message-ID: <76937.rc363437948@nixpkgs.nixlore.dev>
In-Reply-To: <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
References: <76937@nixpkgs.nixlore.dev> <76937.patch.80079a1b898b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76937#discussion_r363437948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -12,14 +12,21 @@ stdenv.mkDerivation rec {
>    };
>  
>    preConfigure = ''
> -    cmakeFlags="-DBUILD_SHARED_LIBS=ON -DPETSC=off"
> +    cmakeFlags="-DBUILD_SHARED_LIBS=ON
> +                -DPETSC=off
> +                -DCMAKE_BUILD_TYPE=Debug

This too, if you use `cmakeBuildType = "Debug"` attribute. Though there should not be a need for this unless you actually enable debugging with `enableDebugging` since Nix will strip the debug symbols otherwise.
