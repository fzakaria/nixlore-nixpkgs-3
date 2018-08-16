From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sauerbraten-r5000: installation fails on NixOS 18.03
Date: Thu, 16 Aug 2018 06:46:23 +0000
Message-ID: <45088.c413443147@nixpkgs.nixlore.dev>
In-Reply-To: <45088@nixpkgs.nixlore.dev>
References: <45088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45088#issuecomment-413443147
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because it does some weird things involving redefining some gcc/glibc-internal stuff. I usually just use the community edition with this expression:

```
{ stdenv, lib, fetchFromGitHub, cmake, SDL2, SDL2_image, libGL, zlib, SDL2_mixer }:
stdenv.mkDerivation {
  name = "sauerbraten-community-edition";
  src = fetchFromGitHub {
    owner = "lheckemann";
    repo = "sdos-test";
    rev = "cfa534e673a90ad826c6556c7e24a42d8ddfb226";
    sha256 = "17mvfbc094h1m576dgs0bj48chf40rdsp5ziyvd5djs6j3qkzpny";
  };
  nativeBuildInputs = [ cmake ];
  buildInputs = [ SDL2 SDL2_image libGL zlib SDL2_mixer ];
  enableParallelBuilding = true;
  SDL2_MIXER_HOME = "${SDL2_mixer}";
  installPhase = ''
    mkdir -p $out/bin
    mv Sauerbraten $out/bin
  '';
}
```
I should probably stick that in NUR or PR it to nixpkgs…
