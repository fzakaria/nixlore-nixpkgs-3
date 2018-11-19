From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 09:13:09 +0000
Message-ID: <50675.c439821614@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439821614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=b9f3d837-bd0c-4a79-9b2e-1ae7d9c9f92f)

Attempted: scalapack, openmolcas, python36Packages.mpi4py

Partial log (click to expand)
```
make[2]: *** [BLACS/TESTING/CMakeFiles/xFbtest.dir/build.make:115: TESTING/xFbtest] Error 1
make[1]: *** [CMakeFiles/Makefile2:1102: BLACS/TESTING/CMakeFiles/xFbtest.dir/all] Error 2
../../lib/libscalapack.so: undefined reference to `MPI_Type_struct'
../../lib/libscalapack.so: undefined reference to `MPI_Attr_get'
collect2: error: ld returned 1 exit status
make[2]: *** [BLACS/TESTING/CMakeFiles/xCbtest.dir/build.make:130: TESTING/xCbtest] Error 1
make[1]: *** [CMakeFiles/Makefile2:1065: BLACS/TESTING/CMakeFiles/xCbtest.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/hqjszn0jcbqgh80bybva4rq7hksp1nhl-scalapack-2.0.2.drv' failed with exit code 2
error: build of '/nix/store/021gsxzzqv8dysv4h2gsfk8xyrc61mjb-openmolcas-18.09.drv', '/nix/store/802va58fqa0rzps82acr6svqp6lvvw3a-python3.6-mpi4py-3.0.0.drv', '/nix/store/hqjszn0jcbqgh80bybva4rq7hksp1nhl-scalapack-2.0.2.drv' failed
```
