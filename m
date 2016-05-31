From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Tue, 31 May 2016 13:03:13 +0000
Message-ID: <15636.c222681446@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-222681446
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer
@domenkozar

what i do:
nix-shell, then it build the dependencies using `emscripten` and afterwards i can use `make` to hack on our project (here at nixcloud.io).

you asked me if `export EMCONFIGURE_JS=2` is a good thing and should be a default? after using it with these 4 targets, it is the only option which makes it work past the 'check if the compiler produces executable code' section. i also figured that you have to set a `$HOME` variable to make `emscripten` work.

# default.nix
```
with import <nixpkgs> { };

let

libz = stdenv.mkDerivation {
  name="libz";

  buildInputs = [ emscripten autoconf automake libtool pkgconfig gnumake ];

   src = fetchurl {
     url = "http://zlib.net/zlib-1.2.8.tar.gz";
     sha256 = "039agw5rqvqny92cpkrfn243x2gd4xn13hs3xi6isk55d2vqqr9n";
   };

  configurePhase = ''
    export EMCONFIGURE_JS=2 

    # Some tests require writing at $HOME
    HOME=$TMPDIR

    emconfigure ./configure --prefix=$out
  '';

  # FIXME unit tests

  buildPhase = ''
    emmake make
  '';
};

json-c = stdenv.mkDerivation rec {
  name = "json-c";

  buildInputs = [ emscripten autoconf automake libtool pkgconfig gnumake ];

  version = "json-c-0.12-20140410";

  src = fetchgit {
    url = "https://github.com/json-c/json-c";
    rev = "refs/tags/${version}";
    sha256 = "1cj9qvsc8djgs0x9g3xb7szgjpmyqkw4gr3pf26qal35lv2wb1ig";
  };

  configurePhase = ''
    export EMCONFIGURE_JS=2

    # Some tests require writing at $HOME
    HOME=$TMPDIR

    ./autogen.sh
    emconfigure ./configure --prefix=$out
  '';

  buildPhase = ''
    emmake make
  '';

# FIXME unit tests

};

xml-js = stdenv.mkDerivation rec {
  name = "xml-js";

  buildInputs = [ emscripten autoconf automake libtool pkgconfig gnumake ];

  src = fetchgit {
    url = "https://github.com/kripken/xml.js";
    rev = "95addcf845fa8393f3d3b1a0f747404a1a51ec2c";
    sha256 = "1sj8y3aakvlhgrwwyhpyq2kn7h53gclck4w0mwvakh8k5fjlgff9";
  };

  configurePhase = ''
    cd libxml2
    export EMCONFIGURE_JS=2

    # Some tests require writing at $HOME
    HOME=$TMPDIR
    autoreconf -if -Wall

    emconfigure ../libxml2/configure --with-http=no --with-ftp=no --with-python=no --with-threads=no --prefix=$out #--with-debug
  '';

  buildPhase = ''
    emmake make
  '';

  # FIXME unit tests

};

# tested to work with emscripten 1.35.4
fastXmlLint = stdenv.mkDerivation rec {
  name = "fastXmlLint";

  buildInputs = [ json-c libz xml-js emscripten gnumake pkgconfig ];

  phases= [ "unpackPhase" "patchPhase" "configurePhase" "buildPhase" "checkPhase" "installPhase" ] ;

  src = ./.;

  configurePhase = ''
    pkg-config --list-all
    pkg-config json-c --libs

    export EMCONFIGURE_JS=2

    # Some tests require writing at $HOME
    HOME=$TMPDIR
  '';

  # wrapping make using 'emmake' would remove the required exports for pkg-config to function properly
  buildPhase = ''
    make
  '';

  # FIXME unit tests
  checkPhase = "";

  # this doesn't make much sense yet
  installPhase = ''
    mkdir $out/
    cp -R *.js* $out/
    cp -R *.xhtml $out/
    cp -R *.html $out/
    cp -R codemirror-5.12 $out/
    cp -R html5-rng $out/
    cp -R libreoffice-relax-ng-example $out/
  '';
};

in

stdenv.mkDerivation rec {

  name = "nlnet-${version}";
  version = "0.0.1";

  shellHook = ''
    export HISTFILE=".zsh_history"
    alias make=colormake
    alias c="while true; do inotifywait * -e modify --quiet > /dev/null; clear; make; done"
    alias s="python -m SimpleHTTPServer"
    alias cl="while true; do inotifywait -e modify --quiet ../* > /dev/null; clear; make| head -n 30; done"
  '';

  buildInputs = [ json-c libz xml-js ] ++ [ colormake nodejs emscripten autoconf automake libtool pkgconfig gnumake strace ltrace python openjdk ];

}
```
# Makefile
```

LIBXML20_CFLAGS += `pkg-config libxml-2.0 --cflags`
LIBXML20_LDFLAGS += `pkg-config libxml-2.0 --libs`

JSONC_CFLAGS += `pkg-config json-c --cflags`
JSONC_LDFLAGS += `pkg-config json-c --libs`

ZLIB_CFLAGS += `pkg-config zlib --cflags`
ZLIB_LDFLAGS += `pkg-config zlib --libs`

all: fastXmlLint.c 
        emcc -O3 -Wall -pedantic -Wextra $(JSONC_CFLAGS) $(ZLIB_CFLAGS) $(LIBXML20_CFLAGS) \
                -c fastXmlLint.c\
                -s AGGRESSIVE_VARIABLE_ELIMINATION=1 \
                --llvm-lto 3 \
                -o fastXmlLint.o 

        # https://github.com/kripken/emscripten/issues/2872
        # so -s EMULATE_FUNCTION_POINTER_CASTS=1
        emcc -O3 -Wall -pedantic -Wextra -std=gnu1x -i fastXmlLint.o  $(JSONC_LDFLAGS) $(ZLIB_LDFLAGS) $(LIBXML20_LDFLAGS)\
                -s EXPORTED_FUNCTIONS="['_validate', '_set_schema', '_my_echo', '_set_schema_file', \
                        '_set_relaxNG_schema', '_set_relaxNG_schema_file', '_validate_NG']" \
                -s ASSERTIONS=2 --emit-symbol-map  \
                -s EMULATE_FUNCTION_POINTER_CASTS=1 \
                --memory-init-file 0 \
                --pre-js pre.js \
                --memory-init-file 1 \
                -s TOTAL_MEMORY=234217728 \
                --llvm-lto 3 \
                --closure 0 \
                -o fastXmlLint.js

```
