From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.blas-ffi: wrong dependency of blas package
Date: Thu, 17 Oct 2019 10:01:38 +0000
Message-ID: <71182.c543102241@nixpkgs.nixlore.dev>
In-Reply-To: <71182@nixpkgs.nixlore.dev>
References: <71182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71182#issuecomment-543102241
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, but when I try to build it, I still get the error : 
`Setup: The pkg-config package 'blas' is required but it could not be found.`
When I replace `{inherit (pkgs) blas;}` with `{blas = pkgs.openblas;}` it compiles.

Maybe the header files are missing in `pkgs.blas` or not at the expected place.
