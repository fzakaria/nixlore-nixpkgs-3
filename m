From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv can't run installers
Date: Wed, 05 Feb 2020 12:52:47 +0000
Message-ID: <54647.c582393367@nixpkgs.nixlore.dev>
In-Reply-To: <54647@nixpkgs.nixlore.dev>
References: <54647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54647#issuecomment-582393367
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryanfitzsimon I updated the URL.

> Would it be possible to add a copy inline for people like myself finding this issue page when searching for a way to run installers?

Not sure what would be a good way to inline it other than the whole derivation.
```nix
{ stdenv, requireFile, buildFHSUserEnv, makeWrapper, patchelfUnstable
, libX11, libXext, libXi, libXrender, libXtst }:

stdenv.mkDerivation rec {
  name = "excelsiorJET-${version}";
  version = "12.0";

  src = requireFile rec {
    name = "jet-1200-eval-en-linux-amd64.bin";
    url = https://www.excelsiorjet.com/evaluate;
    sha256 = "1kfs55bp976b66h3qwi9fxv3jc2zn88xj5k8j7k2nni32x21v071";
  };

  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ patchelfUnstable ];
  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

  unpackEnv = buildFHSUserEnv {
    name = "${name}-unpackEnv";
    runScript = "./${src.name} -batch -no-aftrun";
  };

  unpackPhase = ''
    cp $src ${src.name}
    chmod +x ${src.name}
    ${unpackEnv}/bin/${unpackEnv.name}
  '';

  sourceRoot = "jet${version}-eval-amd64";

  installPhase = ''
    mkdir $out
    rm -f bin/{install.log,jetsetup,renameprofile,x{un,}inst*,uninstall,zip}
    mv bin lib profile* $out
  '';

  fixupPhase = ''
    makeWrapper() {
      echo -e "#!$SHELL\n$1 \$@" >> $2
      chmod +x $2
    }

    local ld=$(< $NIX_CC/nix-support/dynamic-linker)
    for f in $(find $out/bin ! -name \*.so -type f -exec patchelf {} \; -print); do
      patchelf --set-interpreter $ld $f || true
    done

    local awt=$out/bin/rt/lib/amd64/libawt_xawt.so
    patchelf --set-rpath $(patchelf --print-rpath $awt):${stdenv.lib.makeLibraryPath [
      libX11
      libXext
      libXi
      libXrender
      libXtst
    ]} $awt

    wrapProgram $out/bin/xlink
    echo "${patchelfUnstable}/bin/patchelf --set-interpreter $ld \$(basename \$1 .rsp)" >> $out/bin/xlink
  '';
}
```
