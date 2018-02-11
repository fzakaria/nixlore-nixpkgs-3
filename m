From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv cannot find libcxx on Darwin
Date: Sun, 11 Feb 2018 02:05:56 +0000
Message-ID: <34817.c364712842@nixpkgs.nixlore.dev>
In-Reply-To: <34817@nixpkgs.nixlore.dev>
References: <34817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34817#issuecomment-364712842
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this
```nix
#!/usr/bin/env nix-shell --pure
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "darwin-stdenv-test";
  shellHook = ''
    cat << CODE > test.cc
    #include <string>
    CODE
    echo NIX_CFLAGS_COMPILE: $NIX_CFLAGS_COMPILE
    echo NIX_LDFLAGS: $NIX_LDFLAGS
    echo NIX_CXXSTDLIB_COMPILE: $NIX_CXXSTDLIB_COMPILE
    echo NIX_CXXSTDLIB_LINK: $NIX_CXXSTDLIB_LINK
    $CXX -c test.cc
    exit 0
  '';
}
```
returns
```
NIX_CFLAGS_COMPILE: -isystem /nix/store/yd3bi1p0b7wwd0cgjwy77wh549dm5x3d-libc++-4.0.1/include -F/nix/store/69yzhzc71jhxpjg5gzddj6ifvph3fxp5-CF-osx-10.10.5/Library/Frameworks -isystem /nix/store/yd3bi1p0b7wwd0cgjwy77wh549dm5x3d-libc++-4.0.1/include -F/nix/store/69yzhzc71jhxpjg5gzddj6ifvph3fxp5-CF-osx-10.10.5/Library/Frameworks
NIX_LDFLAGS: -L/nix/store/yd3bi1p0b7wwd0cgjwy77wh549dm5x3d-libc++-4.0.1/lib -L/nix/store/yd3bi1p0b7wwd0cgjwy77wh549dm5x3d-libc++-4.0.1/lib
NIX_CXXSTDLIB_COMPILE: -isystem /nix/store/yd3bi1p0b7wwd0cgjwy77wh549dm5x3d-libc++-4.0.1/include/c++/v1
NIX_CXXSTDLIB_LINK: -stdlib=libc++
```
and running this
```nix
#!/usr/bin/env nix-shell --pure
with import <nixpkgs> {};
let
  myCcacheWrapper = ccacheWrapper.override {
    extraConfig = ''
      export CCACHE_COMPRESS=1
      export CCACHE_DIR=/var/cache/ccache
      export CCACHE_UMASK=007
    '';
  };
  myStdenv = overrideCC stdenv myCcacheWrapper;
in
myStdenv.mkDerivation {
  name = "darwin-ccacheStdenv-test";
  shellHook = ''
    cat << CODE > test.cc
    #include <string>
    CODE
    echo NIX_CFLAGS_COMPILE: $NIX_CFLAGS_COMPILE
    echo NIX_LDFLAGS: $NIX_LDFLAGS
    echo NIX_CXXSTDLIB_COMPILE: $NIX_CXXSTDLIB_COMPILE
    echo NIX_CXXSTDLIB_LINK: $NIX_CXXSTDLIB_LINK
    $CXX -c test.cc
    exit 0
  '';
}
```
returns
```
NIX_CFLAGS_COMPILE: -F/nix/store/69yzhzc71jhxpjg5gzddj6ifvph3fxp5-CF-osx-10.10.5/Library/Frameworks -F/nix/store/69yzhzc71jhxpjg5gzddj6ifvph3fxp5-CF-osx-10.10.5/Library/Frameworks
NIX_LDFLAGS:
NIX_CXXSTDLIB_COMPILE:
NIX_CXXSTDLIB_LINK:
test.cc:1:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
1 error generated.
```
