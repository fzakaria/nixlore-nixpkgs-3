From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for a new nix package for openmesh: library for polygonal meshes
Date: Mon, 01 Jun 2020 07:59:14 +0000
Message-ID: <75158.c636679527@nixpkgs.nixlore.dev>
In-Reply-To: <75158@nixpkgs.nixlore.dev>
References: <75158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75158#issuecomment-636679527
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to maintain it, but this derivation will get you up off the ground:

```
{ stdenv, fetchurl, cmake }:
stdenv.mkDerivation rec {
  name = "openmesh-${version}";
  version = "8.0";

  src = fetchurl {
    url = "https://www.openmesh.org/media/Releases/${version}/OpenMesh-${version}.tar.gz";
    sha256 = "10pcaz85044kc8fng7fzr4rgsjr8db4vai8r2xxs7jna4r0d8x49";
  };

  buildInputs = [ cmake ];
}
```
