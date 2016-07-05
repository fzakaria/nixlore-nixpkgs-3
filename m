From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: init at 7.200.1b
Date: Tue, 05 Jul 2016 22:28:44 +0000
Message-ID: <16158.c230621480@nixpkgs.nixlore.dev>
In-Reply-To: <16158@nixpkgs.nixlore.dev>
References: <16158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16158#issuecomment-230621480
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After I had a look at this stuff again, I think this needs some more thought. I don't think armadillo should depend on blas+atlas+openlas, as all of them basically offer the same functionality with different implementations.
(See e.g. https://github.com/NixOS/nixpkgs/pull/8182 )
I think the actual dependencies should be:
- openblas, 
- superlu (for `spsolve` support), 
- hdf5 (for `.load`ing and `.save`ing in HDF5 format)

These are also listed in the "recommended packages" here: http://arma.sourceforge.net/download.html (I think the liblapack-dev is superfluous, as openBLAS comes with lapack by default, which can be seen by some packages here on nixpkgs using `--with-lapack=openblas`)
It seems the arpack functionality was recoded in native C++ and thus arpack is no longer a dependency. (See the `ARMA_USE_NEWARP` flag)

I hope I can find some time to finally figure this out.
