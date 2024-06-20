From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for a new nix package for openmesh: library for polygonal meshes
Date: Thu, 20 Jun 2024 08:02:48 +0000
Message-ID: <75158.c2180061556@nixpkgs.nixlore.dev>
In-Reply-To: <75158@nixpkgs.nixlore.dev>
References: <75158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75158#issuecomment-2180061556
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified from @MostAwesomeDude's version to fit the URL for versions > 10.0:

```nix
{
  lib,
  stdenv,
  fetchurl,
  cmake,
  ...
}:

let
  version = "11.0.0";
  versionParts = builtins.splitVersion version;
  majorVersion = builtins.elemAt versionParts 0;
  minorVersion = builtins.elemAt versionParts 1;
  majorMinorVersion = "${majorVersion}.${minorVersion}";
in
stdenv.mkDerivation rec {
  pname = "openmesh";
  inherit version;

  src = fetchurl {
    url = "https://www.openmesh.org/media/Releases/${majorMinorVersion}/OpenMesh-${version}.tar.gz";
    sha256 = "sha256-x/NdKWc+bbttZbIUwQxMYklSGo8ej4226L3C7teYrtw=";
  };

  buildInputs = [ cmake ];
}
```

Hi @mtola, I saw your comment about the PR. If you have time now, that would be great. If not, I'd be happy to help and create the PR.
