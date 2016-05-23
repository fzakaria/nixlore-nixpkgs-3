From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing is no longer working with latest Syncthing on Android
Date: Mon, 23 May 2016 08:17:31 +0000
Message-ID: <15634.c220915355@nixpkgs.nixlore.dev>
In-Reply-To: <15634@nixpkgs.nixlore.dev>
References: <15634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15634#issuecomment-220915355
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a little package here that I use myself because packaging it with the way it's done currently took me down dependency hell. This uses the `vendor/` dir of the tarball release and works nicely on all my machines.

``` nix
  syncthing-source = pkgs.stdenv.mkDerivation rec {
    name = "syncthing-source";
    version = "0.13.2";

    src = pkgs.fetchurl {
      url = "https://github.com/syncthing/syncthing/releases/download/v${version}/syncthing-source-v${version}.tar.gz";
      sha256 = "02wv6darb91xq1fkdjdw540f0z3hci80mzld2xm5qwjhiprgxn07";
    };

    phases = "unpackPhase buildPhase";

    buildInputs = [ pkgs.go ];

    unpackPhase = "
      mkdir -p $out/gopath/src/github.com/syncthing
      cd $out/gopath/src/github.com/syncthing
      tar xf ${src}
    ";

    buildPhase = ''
      cd $out/gopath/src/github.com/syncthing/syncthing
      export GO15VENDOREXPERIMENT=1
      export GOPATH=$out/gopath
      ${pkgs.go}/bin/go run build.go -no-upgrade tar
      mv $out/gopath/src/github.com/syncthing/syncthing/syncthing-*-v${version}.tar.gz $out/syncthing.tar.gz
      rm -rf $out/gopath
    '';
  };

  syncthing-latest = pkgs.stdenv.mkDerivation rec {
    name = "syncthing-latest";
    src = syncthing-source;

    installPhase = ''
      mkdir -p $out
      cd $out
      tar xf ${syncthing-source}/syncthing.tar.gz

      dir=`echo syncthing-*-v${syncthing-source.version}-noupgrade`
      echo $dir

      mv syncthing-*-v${syncthing-source.version}-noupgrade/* .
      rmdir syncthing-*-v${syncthing-source.version}-noupgrade/

      mkdir bin
      mv syncthing bin
    '';
  };
```
