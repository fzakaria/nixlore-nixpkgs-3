From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 15:33:41 +0000
Message-ID: <37020.rc174827096@nixpkgs.nixlore.dev>
In-Reply-To: <37020.patch.c26a464651bc@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev> <37020.patch.c26a464651bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#discussion_r174827096
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, libusb, cmake, wxGTK30, mesa, libX11, soapysdr, sqlite, doxygen, gnuplot ? null }:
> +
> +stdenv.mkDerivation rec {
> +  version = "17.12.0";
> +  name = "LimeSuite-${version}";
> +
> +  src = fetchurl {

I think `fetchFromGitHub` is the preferred method:
  src = fetchFromGitHub {
    owner = "myriadrf";
    repo = "LimeSuite";
    rev = "v${version}";
    sha256 = "1rd79xxnwr62fmy2vq895jyiqnz6lm4p8bl09adjqqm4y5npryf9";
  };
