From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccache doesn't work with g++
Date: Tue, 28 Jul 2015 05:56:32 +0000
Message-ID: <9022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9022
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I enable ccache, I can't use g++ compiler. Compilation ends with error
`g++: error: /x86_64-unknown-linux-gnu: No such file or directory`

Steps to reproduce:
In working folder I have two files. **build.nix**:
``` nix
{ }:

let
  system = "x86_64-linux";
  config.replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
  config.packageOverrides = pkgs: {
   ccacheWrapper = pkgs.ccacheWrapper.override {
     extraConfig = ''
       export CCACHE_COMPRESS=1 CCACHE_BASEDIR=/tmp CCACHE_DIR=/nix/.ccache CCACHE_UMASK=002 CCACHE_MAXSIZE=5G
     '';
   };
  };

  pkgs = import <nixpkgs> { inherit config system; };

  callPackage = pkgs.lib.callPackageWith (pkgs // self);

  self = {
    hello = callPackage ./hello.nix { };
  };
in
self
```
And **hello.nix**:
``` nix
{ stdenv }:

stdenv.mkDerivation rec {
  name = "hello";

  src = null;

  buildCommand = ''
    mkdir -pv $out
    cd $out
    echo "int main(void){return 0;}" > hello.cpp
    ${stdenv.cc}/bin/g++ hello.cpp
  '';
}
```
Build it using `nix-build build.nix -A hello` and as the result I see this error `g++: error: /x86_64-unknown-linux-gnu: No such file or directory`

ccache wrapper for g++ contains this code, that leads to an error:
``` sh
if [[ "/nix/store/w92hx602g8r361x039c7yfvhpyvd3fv6-ccache-links/bin/g++" = *++ ]]; then
    if  echo "$@" | grep -qv -- -nostdlib; then
        NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE ${NIX_CXXSTDLIB_COMPILE--isystem  -isystem /x86_64-unknown-linux-gnu}"
        NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK $NIX_CXXSTDLIB_LINK"
    fi
fi
```
This code was introduced with commit f91dea4c0be410c52d8131d6a1237f04b1b8da71

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9022
