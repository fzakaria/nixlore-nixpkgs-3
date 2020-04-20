From: "adegomme" <adegomme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3[7,8]Packages.scipy fails to build on master
Date: Mon, 20 Apr 2020 23:23:22 +0000
Message-ID: <85637.c616861839@nixpkgs.nixlore.dev>
In-Reply-To: <85637@nixpkgs.nixlore.dev>
References: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637#issuecomment-616861839
X-GitHub-Login: adegomme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had an issue which may be related when upgrading, numpy fails to build indeed, complaining about blas/lapack missing, while it was working before.

numpy.distutils.system_info.NotFoundError: No lapack/blas resources found.

when looking at the numpy/distutils/site.cfg file there is something odd
[openblas]
include_dirs=/nix/store/3gia15f4i46fvxxr6n4n3jlp8di2rxyw-blas-3/include:/nix/store/qrfg733cck2znlfp7bagrlqsrjxja9bm-lapa
ck-3/include
library_dirs=/nix/store/3gia15f4i46fvxxr6n4n3jlp8di2rxyw-blas-3/lib:/nix/store/qrfg733cck2znlfp7bagrlqsrjxja9bm-lapack-3
/lib

the library_dirs exist, but the include_dirs ones don't exist, there is only a lib folder in both /nix/store/3gia15f4i46fvxxr6n4n3jlp8di2rxyw-blas-3/ and /nix/store/qrfg733cck2znlfp7bagrlqsrjxja9bm-lapa
ck-3/

the corresponding include files seem to be located elsewhere, with include folders available in /nix/store/4qsm27xznwbr5jsr7vrqiisgf1x32m8q-blas-3-dev (cblas.h and another) and /nix/store/spin20lh423dk5xa9wq1jp9mw1ia1775-lapack-3-dev (lapack.h and co)

just my two cents as I have no idea whether this will be useful or not.

Just saw the bisect and the pointed commit seems indeed to touch include_dirs and library_dir, so I leave that here.
