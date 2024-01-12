From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-anthy doesn't include kasumi
Date: Fri, 12 Jan 2024 03:27:20 +0000
Message-ID: <85082.c1888374810@nixpkgs.nixlore.dev>
In-Reply-To: <85082@nixpkgs.nixlore.dev>
References: <85082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85082#issuecomment-1888374810
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kasumi can be relatively easily packaged for nix:
```nix
{ lib, stdenv, fetchurl, gtk3, pkg-config, anthy, ... }:

stdenv.mkDerivation rec {
  pname = "kasumi";
  version = "2.6";

  src = fetchurl {
    url = "https://github.com/fujiwarat/kasumi-unicode/releases/download/${version}/${pname}-unicode-${version}.tar.gz";
    sha256 = "sha256-wpWIyDMSl2v7FlI/7hkhKBYxJ0X0A/GPWAMW5epcSZs=";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ anthy gtk3 ];
  env.CXXFLAGS = "-std=c++14";
  env.CFLAGS = "-Wno-error=incompatible-pointer-types";

  meta = with lib; {
    description = "A dictionary management tool for Anthy";
    homepage = "https://github.com/fujiwarat/kasumi-unicode";
    license = licenses.gpl2;
    platforms = platforms.linux;
  };
}
```
however, I wonder whether it's really necessary
* you can just edit `.anthy/private_words_default` by hand (it's just lines of `reading #category*priority spelling`, see [here](https://github.com/fujiwarat/kasumi-unicode/blob/1d00344e7bc17800ff6d9fb40535f389f2564c12/KasumiWordType.cxx#L36-L72) for the possible categories)
* a home-manager module that controls that file would be more nixish.
