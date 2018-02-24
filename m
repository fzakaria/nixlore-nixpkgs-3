From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Sat, 24 Feb 2018 22:55:45 +0000
Message-ID: <35436.c368266848@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-368266848
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked. Just an ugly workaround however.

Specifically, changing shell.nix to this...
~~~
{ pkgs ?
(import <nixpkgs>) {} }:
with pkgs;

stdenv.mkDerivation {
  name = "MachineLearningEnv";
  buildInputs = [

    ]
    ++ (with python36Packages; [
    (scikitlearn.overridePythonAttrs (oldAttrs: {
    checkPhase ="HOME=$TMPDIR OMP_NUM_THREADS=1 nosetests --doc\
test-options=+SKIP $out/${python.sitePackages}/sklearn/" ;}
      )
    )
    ]);

}
~~~
