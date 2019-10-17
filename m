From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.blas-ffi: wrong dependency of blas package
Date: Thu, 17 Oct 2019 00:40:26 +0000
Message-ID: <71182.c542947125@nixpkgs.nixlore.dev>
In-Reply-To: <71182@nixpkgs.nixlore.dev>
References: <71182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71182#issuecomment-542947125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the expression seems to be pulling from pkgs.blas
```
  "blas-ffi" = callPackage
    ({ mkDerivation, base, blas, netlib-ffi }:
     mkDerivation {
       pname = "blas-ffi";
       version = "0.1";
       sha256 = "1zmw1x37ayssplj8w01ivfyh2jjg906c389cjah4hpn5dpb7p9w5";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [ base netlib-ffi ];
       libraryPkgconfigDepends = [ blas ];
       description = "Auto-generated interface to Fortran BLAS";
       license = stdenv.lib.licenses.bsd3;
       hydraPlatforms = stdenv.lib.platforms.none;
       broken = true;
     }) {inherit (pkgs) blas;};
```
