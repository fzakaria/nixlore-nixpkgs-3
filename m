From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: another iteration
Date: Mon, 25 Feb 2019 10:50:19 +0000
Message-ID: <56200.rc259770200@nixpkgs.nixlore.dev>
In-Reply-To: <56200.rc259766477@nixpkgs.nixlore.dev>
References: <56200@nixpkgs.nixlore.dev> <56200.rc259766477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56200#discussion_r259770200
X-GitHub-Login: FRidh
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

Probably yes. `gdal-config` requires it to be in `nativeBuildInputs`, but we also build against it so also in `buildInputs`.
