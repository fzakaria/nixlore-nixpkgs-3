From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Tue, 31 Jul 2018 05:40:50 +0000
Message-ID: <42924.c409101368@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-409101368
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kidd, I think that what @dotlambda is saying is to try something like this in your `default.nix`:
```
with import <nixpkgs> {};

let myWerkzeug = python3Packages.werkzeug.overrideAttrs (oldAttrs: rec {
  postPatch = ''
  substituteInPlace werkzeug/_reloader.py \
    --replace "rv = [sys.executable]" "return sys.argv"
  '';
  doCheck = false;
}); in stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    python3
    python3Packages.flask
    myWerkzeug
  ];
}
```
I'm using `overrideAttrs` because I think that's a shorter version. Also not using `python3.withPackages`. Hope it's useful 😄
