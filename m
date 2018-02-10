From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccacheStdenv cannot find libcxx on Darwin
Date: Sat, 10 Feb 2018 18:41:35 +0000
Message-ID: <34817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34817
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The title says it all. I ran this on Darwin:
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
  buildInputs = [ libcxx ];
  shellHook = ''
    cat << CODE > test.cc
    #include <string>
    CODE
    $CXX -c test.cc
    exit 0
  '';
}
```
It succeeded. Then, I removed `libcxx` from `buildInputs` and ran it again. I saw
```
test.cc:1:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
1 error generated.
```
## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(mnacamura): `"darwin, nixpkgs-18.03pre127302.e860b651d6e"`
 - nixpkgs: `/Users/mnacamura/Repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34817
