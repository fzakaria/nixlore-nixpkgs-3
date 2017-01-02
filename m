From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Mon, 02 Jan 2017 13:50:12 +0000
Message-ID: <21166.c269974893@nixpkgs.nixlore.dev>
In-Reply-To: <21166@nixpkgs.nixlore.dev>
References: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166#issuecomment-269974893
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and by `48 hours` I mean `8 days`... this is what I have:

```nix

rec {
mutatedScript = { stdenv, shellcheck }:
{ name, src, mutate, doCheck ? true }:
stdenv.mkDerivation {
    inherit name src doCheck;

    loc = "./${name}";

    unpackPhase = ''
      cp $src $loc
    '';

    buildPhase = mutate;

    postBuild = ''
     patchShebangs $loc
    '';

    checkPhase = ''
      ${shellcheck}/bin/shellcheck -x $loc
    '';

    installPhase = ''
     install -D -m755 $loc $out
    '';
};

  prenew = mutatedScript {
    name = "pre-new";
    src = ./pre-new.sh;
    mutate = ''
      substituteInPlace $loc \
        --replace "%isync%" "${isync}"
    '';
  };

}
```

and pre-new.sh:
```bash
#!/bin/bash

set -eux
set -o pipefail

%isync%/bin/mbsync tumblr
```
