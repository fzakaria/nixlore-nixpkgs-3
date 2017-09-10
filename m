From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Sun, 10 Sep 2017 21:48:39 +0000
Message-ID: <28368.c328374447@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-328374447
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou: Got petsc compiling and passing the checkPhase. This was probably due to using `openblas` instead of `openblasCompat`.
This now should support openblas, openmpi, suitesparse, hwloc, scotch, fftw, netcdf, hdf5, superlu and metis.
Compared to [homebrew](https://github.com/Homebrew/homebrew-science/blob/master/petsc.rb), there is still room for improvement:
- parmetis
- scalapack
- hypre
- sundials
- homebrew builds both `with-scalar-type=real` and `with-scalar-type=complex`
- It seems most of the programs installed to `bin` are not really useful. Should they even be installed?
