From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 14:24:26 +0000
Message-ID: <20016.c257307119@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257307119
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some failing test case:
``` nix
{ pkgs ? import <nixpkgs> {}
, imageName ? "some-registry.com/foo/bar"
, tagName ?  "foobar"
}:


let

  inherit (pkgs) stdenv nodejs;

  mkRuntimeDep = pkg: name: stdenv.mkDerivation {
    name = "runtime-dep-${name}";
    src = pkg;
    installPhase = ''
      mkdir -p $out
      echo ${pkg} >> $out/depend_on-${name}
    '';
  };

  nodejsDep = mkRuntimeDep nodejs "nodejs";

  nodejsImage = pkgs.dockerTools.buildImage {
    name = imageName + "-nodejs";
    tag = tagName;
    fromImage = null;
    contents = [ nodejsDep ];
  };

in
  pkgs.dockerTools.buildImage {
    fromImage = nodejsImage;

    name = imageName;
    tag = tagName;

    runAsRoot = ''
      #!${stdenv.shell}
      ${pkgs.dockerTools.shadowSetup}
      groupadd -r app
      useradd -r -g app -d / -M app
    '';

    config = {
      Env = [ "NODE_ENV=production" ];
      Cmd = [ "${nodejs}/bin/node"];
      ExposedPorts = {
        "3000/tcp" = {};
      };
    };
  }
```
I guess it could be smaller since the mkRuntimeDep stuff is not relevant for this but anyway: this yields the error.
