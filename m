From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: another iteration
Date: Mon, 25 Feb 2019 10:41:00 +0000
Message-ID: <56200.rc259766477@nixpkgs.nixlore.dev>
In-Reply-To: <56200@nixpkgs.nixlore.dev>
References: <56200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56200#discussion_r259766477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
> @@ -14,24 +15,35 @@ buildPythonPackage rec {
>  
>    CXXFLAGS = stdenv.lib.optionalString stdenv.cc.isClang "-std=c++11";
>  
> +  nativeBuildInputs = [
> +    gdal # for gdal-config

@FRidh Just wanted to let you know that I believe this is a situation where a package needs to be in `nativeBuildInputs` as well as `buildInputs`.
