From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Fri, 21 Jul 2017 08:32:08 +0000
Message-ID: <27505.c316940033@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316940033
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just using openblasCompat instead of openblas seems to "solve" the problem :
```cpp
//testarma.cpp
#define ARMA_USE_LAPACK
#define ARMA_DONT_USE_WRAPPER
#include <armadillo>
using namespace arma;
int main() {
    mat U, V, X = randu<mat>(9, 9);
    vec s;
    svd(U,s,V,X);
    return 0;
}
```
```nix
#default.nix
with import <nixpkgs> {};
with pkgs; stdenv.mkDerivation {
    name = "testarma";
    src = ./.;
    buildInputs = [ armadillo openblasCompat ];  # ok 
    #buildInputs = [ armadillo openblas ];       # svd(): decomposition failed
    buildPhase = "g++ -std=c++11 -o testarma testarma.cpp -larmadillo -lopenblas";
    installPhase = "mkdir -p $out/bin; cp testarma $out/bin";
 }
```
