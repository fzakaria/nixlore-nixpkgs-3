From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Sun, 29 May 2016 12:58:56 +0000
Message-ID: <15636.c222359338@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-222359338
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

i've been playing with `stdenv.mkDerivation` but what used to work interactively inside a nix-shell seems to fail in `mkDerivation`. any idea why?

```
json-c = stdenv.mkDerivation rec {
  name = "json-c";

  buildInputs = [ emscripten autoconf automake libtool pkgconfig gnumake ];

  src = ../json-c;

  configurePhase = ''
    export EMCONFIGURE_JS=2 
    ./autogen.sh
    emconfigure ./configure
  '';

  buildPhase = ''
    emmake make
  '';


  installationPhase = ''
    ...
  '';

};
```
