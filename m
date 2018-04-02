From: "joestein" <joestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python grpcio doesn't build on darwin
Date: Mon, 02 Apr 2018 14:53:01 +0000
Message-ID: <33765.c377946995@nixpkgs.nixlore.dev>
In-Reply-To: <33765@nixpkgs.nixlore.dev>
References: <33765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33765#issuecomment-377946995
X-GitHub-Login: joestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation works now
```
with import <nixpkgs> { };

let
  custom = rec {

    gflags = pkgs.gflags.overrideDerivation (old: rec {
          prePatch = "mv BUILD BUILD.bazel";
        });
      

    grpc = pkgs.grpc.overrideDerivation (old: rec {
        prePatch = "mv BUILD BUILD.bazel";
          buildInputs = [ gflags ];
        });
    
    my_grpcio = python27.pkgs.buildPythonPackage rec {
      pname = "grpcio";
      version = "1.7.3";

      src = python27.pkgs.fetchPypi {
        inherit pname version;
        sha256 = "1wkrxj1jmf2dyx207fc9ysyns9h27gls3drgg05mzdckjqr5lnl6";
      };    
      nativeBuildInputs = [ cmake pkgconfig ];
    
      cmakeFlags =
      [ "-DgRPC_ZLIB_PROVIDER=package"
        "-DgRPC_CARES_PROVIDER=package"
        "-DgRPC_SSL_PROVIDER=package"
        "-DgRPC_PROTOBUF_PROVIDER=package"
        "-DgRPC_GFLAGS_PROVIDER=package"
      ];
      
      enableParallelBuilds = true;

      buildInputs = [ zlib c-ares c-ares.cmake-config openssl protobuf gflags darwin.cctools python27Packages.protobuf python27Packages.enum34 python27Packages.futures python27Packages.six ];

      preBuild = "unset AR";

      meta = with stdenv.lib; {
        description = "HTTP/2-based RPC framework";
        license = lib.licenses.bsd3;
        homepage = "https://grpc.io/grpc/python/";
        maintainers = with maintainers; [ tbd ];
      };
    };
  };
in stdenv.mkDerivation {
    name = "grpceio";
    buildInputs = [  custom.my_grpcio ];
}
```
