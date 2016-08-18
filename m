From: "ag91" <ag91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle2016: sledgehammer exit code 127.
Date: Thu, 18 Aug 2016 10:58:04 +0000
Message-ID: <17659.c240690926@nixpkgs.nixlore.dev>
In-Reply-To: <17659@nixpkgs.nixlore.dev>
References: <17659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17659#issuecomment-240690926
X-GitHub-Login: ag91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

after some experimenting, I found a hack to make Isabelle work in Nixos Emu x64:
```
{ }:
let
    pkgs = import <nixpkgs> {};
    stdenv = pkgs.stdenv;
    perl = pkgs.perl;
    polyml = pkgs.polyml;
    eprover = pkgs.eprover;
    spass = pkgs.spass;
    z3 = pkgs.z3;
    nettools = pkgs.nettools;
    java = if stdenv.isLinux then pkgs.jdk else pkgs.jre;

    isabelle = pkgs.stdenv.lib.overrideDerivation pkgs.isabelle (oldAttrs : {

         buildInputs = [ perl polyml eprover spass z3 ]
             ++ stdenv.lib.optionals (!stdenv.isDarwin) [ nettools java ];

         postPatch = ''
           ENV=$(type -p env)
           patchShebangs "."
           substituteInPlace lib/Tools/env \
             --replace /usr/bin/env $ENV
           substituteInPlace lib/Tools/install \
             --replace /usr/bin/env $ENV
           sed -i 's|isabelle_java java|${java}/bin/java|g' lib/Tools/java
           substituteInPlace etc/settings \
             --subst-var-by ML_HOME "${polyml}/bin"
           substituteInPlace contrib/jdk/etc/settings \
             --replace ISABELLE_JDK_HOME= '#ISABELLE_JDK_HOME='
           substituteInPlace contrib/polyml-*/etc/settings \
             --replace '$POLYML_HOME/$ML_PLATFORM' ${polyml}/bin \
             --replace '$POLYML_HOME/$PLATFORM/polyml' ${polyml}/bin/poly
           substituteInPlace lib/scripts/run-polyml* lib/scripts/polyml-version \
             --replace '$ML_HOME/poly' ${polyml}/bin/poly
           cd ./contrib/exec_process-1.0.3/
           ./build x86_64-linux/
           ./build x86-linux/
           cd ../..
           # the follow works only for x64: remove the _64 bit from the target directory for 32 bit architectures
           cp ${eprover}/bin/epclextract contrib/e-1.8/x86_64-linux/epclextract
           cp ${eprover}/bin/eproof contrib/e-1.8/x86_64-linux/eproof
           cp ${eprover}/bin/eproof_ram contrib/e-1.8/x86_64-linux/eproof_ram
           cp ${eprover}/bin/eprover contrib/e-1.8/x86_64-linux/eprover
           cp ${spass}/bin/SPASS contrib/spass-3.8ds/x86_64-linux/SPASS
           cp ${z3}/bin/z3 contrib/z3-4.4.0pre/x86_64-linux/z3
         '';
       });
in stdenv.mkDerivation {
    name = "isaenv";

    buildInputs = [ isabelle ];

}

```
this derivation substitutes the broken provers and rebuilds the exec-process executable.
What I do not like of this solution: the provers are not the same (versions) of the Isabelle distribution, and this works only for x64 -- if you use a 32 bit you have just to change (take away the_64 bit from the target directory name) the derivation after the comment in the postPatch phase.
However it works.
Hopefully someone more expert than me can propose a better solution!
Thanks again!!
