From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 09:25:54 +0000
Message-ID: <50675.c439825792@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439825792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=bb5b24df-2a5d-4cbd-a107-f79d4029c6c8)

Attempted: python36Packages.mpi4py

The following builds were skipped because they don't evaluate on x86_64-darwin: scalapack, openmolcas

Partial log (click to expand)
```
  __pyx_t_3 = ((PyObject *)__pyx_f_6mpi4py_3MPI_new_Datatype(MPI_LB)); if (unlikely(!__pyx_t_3)) __PYX_ERR(21, 863, __pyx_L1_error)
                                                             ^~~~~~
                                                             MPI_IO
/nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0/include/mpi.h:513:5: note: 'MPI_IO' declared here
    MPI_IO,
    ^
6 warnings and 8 errors generated.
error: command '/nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0/bin/mpicc' failed with exit status 1
builder for '/nix/store/j5zkpkpz2vr61wsz3330xx0ikvw87fvq-python3.6-mpi4py-3.0.0.drv' failed with exit code 1
error: build of '/nix/store/j5zkpkpz2vr61wsz3330xx0ikvw87fvq-python3.6-mpi4py-3.0.0.drv' failed
```
