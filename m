From: "joestein" <joestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python grpcio doesn't build on darwin
Date: Fri, 12 Jan 2018 03:04:50 +0000
Message-ID: <33765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33765
X-GitHub-Login: joestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Getting an error trying to build grpcio 1.7.3 on darwin

make: Circular /private/var/folders/4k/jpntp1hn6b7c9ymh7v044b9h0000gn/T/nix-build-python2.7-grpcio-1.7.3.drv-0/grpcio-1.7.3/libs/opt/libares.a <- /private/var/folders/4k/jpntp1hn6b7c9ymh7v044b9h0000gn/T/nix-build-python2.7-grpcio-1.7.3.drv-0/grpcio-1.7.3/libs/opt/libz.a dependency dropped.
ar: illegal option -- /
usage:  ar -d [-TLsv] archive file ...
       	ar -m [-TLsv] archive file ...
       	ar -m [-abiTLsv] position archive file ...
       	ar -p [-TLsv] archive [file ...]
       	ar -q [-cTLsv] archive file ...
       	ar -r [-cuTLsv] archive file ...
       	ar -r [-abciuTLsv] position archive file ...
       	ar -t [-TLsv] archive [file ...]
       	ar -x [-ouTLsv] archive [file ...]
make: *** [Makefile:8459: /private/var/folders/4k/jpntp1hn6b7c9ymh7v044b9h0000gn/T/nix-build-python2.7-grpcio-1.7.3.drv-0/grpcio-1.7.3/libs/opt/libares.a] Error 1

### Steps to reproduce
```
with import <nixpkgs> { };

let
  my_grpcio = python27.pkgs.buildPythonPackage rec {
    pname = "grpcio";
    version = "1.7.3";

    src = python27.pkgs.fetchPypi {
      inherit pname version;
      sha256 = "1wkrxj1jmf2dyx207fc9ysyns9h27gls3drgg05mzdckjqr5lnl6";
    };

    buildInputs = [ python27Packages.protobuf python27Packages.enum34 python27Packages.futures python27Packages.six ];

    meta = with stdenv.lib; {
      description = "HTTP/2-based RPC framework";
      license = lib.licenses.bsd3;
      homepage = "https://grpc.io/grpc/python/";
      maintainers = with maintainers; [ tbd ];
    };
  };
in
stdenv.mkDerivation {
    name = "grpc";
    buildInputs = [ my_grpcio ];
}
```
nix-shell grpcio.nix

## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.8`
 - channels(joestein): `"nixpkgs-18.03pre125021.73a01aa028c"`
 - nixpkgs: `/Users/joestein/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33765
