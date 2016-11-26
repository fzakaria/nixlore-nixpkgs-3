From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 59f6aec0b -> 53d29f9
Date: Sat, 26 Nov 2016 21:18:36 +0000
Message-ID: <20744.c263086501@nixpkgs.nixlore.dev>
In-Reply-To: <20744@nixpkgs.nixlore.dev>
References: <20744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20744#issuecomment-263086501
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had time to look at this but at some point I used the Python branch myself and this was the expression I used:
```nix
{ stdenv, fetchFromGitHub, python3Packages, xrandr }:

stdenv.mkDerivation rec {
  name = "autorandr-${version}";
  version = "20160509";

  src = fetchFromGitHub {
    owner = "phillipberndt";
    repo = "autorandr";
    rev = "6cd92b657027423721a29dfe0c7080483cdfc81e";
    sha256 = "01m8q8jqz8jmvsfpw1jb13yc11wrfim9hj7c496advp21krj7ynz";
  };

  buildInputs = [ python3Packages.python python3Packages.wrapPython ];

  patchPhase = ''
    substituteInPlace autorandr.py \
      --replace "popen(\"xrandr" "popen(\"${xrandr}/bin/xrandr" \
      --replace "\"xrandr\"" "\"${xrandr}/bin/xrandr\""
  '';

  installPhase = ''
    mkdir -p $out/bin $out/etc/bash_completion.d
    cp -v contrib/bash_completion/autorandr $out/etc/bash_completion.d
    cp -v autorandr.py $out/bin/autorandr

    wrapPythonPrograms
  '';

  meta = with stdenv.lib; {
    description = "Automatic display configuration selector based on connected devices";
    homepage = https://github.com/phillipberndt/autorandr/;
    maintainers = [ maintainers.coroa ];
    license = licenses.gpl3Plus;
  };
}
```
I don't know how relevant it is now but maybe there is something of interest to have there? I notice, for example, that the bash completion is not installed in this proposed PR.

Also, since the package is built from a git revision and not a formal release I believe the name should include "unstable" , i.e., `name = "autorandr-unstable-${date}";`. See https://nixos.org/nixpkgs/manual/#sec-package-naming
