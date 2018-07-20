From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Fri, 20 Jul 2018 03:50:45 +0000
Message-ID: <43723.c406481443@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-406481443
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Can you confirm that moving `dask` to `buildInputs` is the correct idea? The package does build without it, however while other packages can use `image-match` without the `dask` dependency, they cannot install it unless they also specify `dask` in their `buildInputs`. So maybe it's better that `dask` should be propagated, even if it isn't used.

Basically any subsequent derivation `buildPythonPackage` or `buildPythonApplication` will fail to install the dependency since it will try to build the `setup.py` which will try to install `dask`. If they put `dask` in their `buildInputs` it will work.

However it doesn't make much sense that whenever `scikitimage` is installed, it only works if `dask` is also brought in. If this keeps happening, then `scikitimage` should just have `dask` as well.
