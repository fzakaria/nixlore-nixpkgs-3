From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CLASSPATH not set
Date: Sun, 13 Sep 2015 23:11:20 +0000
Message-ID: <9847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9847
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing java libraries with nix, they do not appear in the CLASSPATH, when installed in $out/shared/java/. Even though it should, given the documentation. I'm using jdk8.

Simple example:
``` bash
$ tree
.
├── default.nix
├── libtest
│   └── Test.java
└── test
    └── Main.java
```
I have listed the files below. Everything compiles fine if I first build libtest using `nix-build -A libtest` and then add the result folde as a class path:

CLASSPATH=../result/share/java/libtest.jar javac Main.java

But it does not work if I run `nix-build -A test`.
```
these derivations will be built:
  /nix/store/nh4d1yr2g3pcrn39az4fqp56w7drkjzn-test.drv
building path(s) ‘/nix/store/lkygy0zi7l2fa9djj1i35nrm4wnqdiac-test’
unpacking sources
unpacking source archive /nix/store/py67xcr8pg4pf1a2ca1ghn056wa9jbkv-test
source root is test
patching sources
configuring
no configure script, doing nothing
building
Main.java:1: error: package libtest does not exist
import libtest.Test;
              ^
Main.java:6: error: cannot find symbol
        Test.hello();
        ^
  symbol:   variable Test
  location: class Main
2 errors
builder for ‘/nix/store/nh4d1yr2g3pcrn39az4fqp56w7drkjzn-test.drv’ failed with exit code 1
error: build of ‘/nix/store/nh4d1yr2g3pcrn39az4fqp56w7drkjzn-test.drv’ failed
```
Which is not strange given, that the classpath is empty.
```
> nix-shell -A test
> echo $CLASSPATH

```
### default.nix
``` nix
let pkgs = import <nixpkgs> {};
in 
{stdenv ? pkgs.stdenv, jdk ? pkgs.jdk8}:
rec { 
  libtest = stdenv.mkDerivation { 
    name = "libtest";
    src = ./.;
    buildInputs = [ jdk ];
    buildPhase = '' javac libtest/Test.java '';
    installPhase = ''
      mkdir -p $out/share/java
      jar cf $out/share/java/libtest.jar libtest/Test.class
    '';
  };
  test = stdenv.mkDerivation { 
    name = "test";
    src = ./test;
    buildInputs = [ jdk libtest ];
    buildPhase = "javac Main.java";
    installPhase = ''
      mkdir -p $out/share/java
      jar cf $out/share/java/test.jar Main.class
    '';
  };
}
```
### Test.java
``` java
package libtest;
public class Test {
    public static void hello () {
        System.out.println("Hello, World");
    }
}
```
### Main.java
``` java
import libtest.Test;

public class Main { 

    public static void main (String[] args) { 
        Test.hello();
    }
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9847
