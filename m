From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost missing dependency on which
Date: Fri, 26 Jan 2018 01:41:26 +0000
Message-ID: <34263.c360658843@nixpkgs.nixlore.dev>
In-Reply-To: <34263@nixpkgs.nixlore.dev>
References: <34263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34263#issuecomment-360658843
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't include output of nix-shell, because on my machine it takes ages to run it. I fixed that, sorry.

The output of nix-shell is quite misleading too. It prints that my system is 14.12, while in reality my system is based on 17.09 5a2cfb2f9e9.

Here is a better reprocase. I did a small change to trigger rebuild.

```
$ git co 5a2cfb2f9e9
$ git diff
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 22ef02023f8..c6a0ca968ed 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -87,6 +87,7 @@ let
   crossB2Args = concatStringsSep " " (genericB2Flags ++ crossB2Flags);
 
   builder = b2Args: ''
+
     ./b2 ${b2Args}
   '';

$ nix-build -A boost164
these derivations will be built:
  /nix/store/6m4ldff33bxzmvy8a9iqw8446kfq9fca-boost-1.64.0.drv
building path(s) ‘/nix/store/6ycx3wcg2ff5whr85ps7yp85nw9gbbdg-boost-1.64.0-dev’, ‘/nix/store/lqj71dq2qlq60lq8cywl5zaq0fykgns3-boost-1.64.0’
unpacking sources
unpacking source archive /nix/store/irsrr4ka8nbk77qkiqj7irmj15il5h0q-boost_1_64_0.tar.bz2
source root is boost_1_64_0
setting SOURCE_DATE_EPOCH to timestamp 1492397336 of file boost_1_64_0/libs/libraries.htm
patching sources
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/lqj71dq2qlq60lq8cywl5zaq0fykgns3-boost-1.64.0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --with-python=/nix/store/f8phnzpvr67l1r18xbhbwsr4cskqacys-python-2.7.14/bin/python2.7 --with-icu=/nix/store/7gp3v0jjpxmykj3zhzlrda07nmhakskr-icu4c-58.2-dev
./bootstrap.sh: line 27: which: command not found
Building Boost.Build engine with toolset gcc... tools/build/src/engine/bin.linuxx86_64/b2
Detecting Python version... 2.7
Detecting Python root... /nix/store/f8phnzpvr67l1r18xbhbwsr4cskqacys-python-2.7.14
Unicode/ICU support for Boost.Regex?... /nix/store/7gp3v0jjpxmykj3zhzlrda07nmhakskr-icu4c-58.2-dev
Generating Boost.Build configuration in project-config.jam...

Bootstrapping is done. To build, run:

    ./b2
    
To adjust configuration, edit 'project-config.jam'.
Further information:

   - Command line help:
     ./b2 --help
     
   - Getting started guide: 
     http://www.boost.org/more/getting_started/unix-variants.html
     
   - Boost.Build documentation:
     http://www.boost.org/build/doc/html/index.html

building
^Cerror: interrupted by the user
```
