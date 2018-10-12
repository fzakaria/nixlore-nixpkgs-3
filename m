From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Fri, 12 Oct 2018 09:40:26 +0000
Message-ID: <48205.c429267879@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-429267879
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, by adding `-B${pkgs.avrlibc}/avr/lib` the build now succeeds!

You wrapper derivation can probably be simplified to:
```nix
avrgcc-wrapper = pkgs.stdenv.mkDerivation rec {
  name = "avrgcc-wrapper-${version}";
  version = pkgs.stdenv.lib.strings.getVersion pkgs.avrgcc.name;
  nativeBuildInputs = [ pkgs.makeWrapper ];
  buildCommand = ''
    mkdir -p $out/bin
    for exe in gcc g++; do
      makeWrapper "${pkgs.avrgcc}/bin/avr-$exe" "$out/bin/avr-$exe" --add-flags "-B${pkgs.avrlibc}/avr/lib -isystem ${pkgs.avrlibc}/avr/include"
    done
    ln -s ${pkgs.avrgcc}/lib $out
  '';
};
```

But I don't feel competent to add it to nixpkgs, so I'm leaving this issue open for now.
