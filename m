From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: init at 1.0.1
Date: Fri, 09 Aug 2019 11:14:01 +0000
Message-ID: <66358.rc312433841@nixpkgs.nixlore.dev>
In-Reply-To: <66358.patch.6a8bc3fe558e@nixpkgs.nixlore.dev>
References: <66358@nixpkgs.nixlore.dev> <66358.patch.6a8bc3fe558e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66358#discussion_r312433841
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openxr-loader/default.nix b/pkgs/development/libraries/openxr-loader/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, cmake, python3, libX11, libXxf86vm, libXrandr }:
> +
> +stdenv.mkDerivation rec {
> +  name = "openxr-loader-${version}";

Please consider using ``pname``.
