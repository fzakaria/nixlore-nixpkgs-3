From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Fri, 05 Jun 2020 19:32:55 +0000
Message-ID: <77714.c639746307@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-639746307
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer
This is from a few weeks ago, but it seems to mostly still apply.
Many of these errors indeed seem unrelated to pillow.

Results from building individual packages
``` md
Failers:

-   ib-controller: N/A - uses requireFile
-   python37Packages.aplpy - unrelated (?) test failures
[x] python37Packages.arviz
[x] python37Packages.baselines
[x] python37Packages.batchgenerators - Could not find a version that satisfies the requirement pillow<7.1 (from batchgenerators==0.20.1) (also 0.20.0) ## FIXED with 0c9c0d6feb3005686174d016b8341c2980061ca7
-   python37Packages.blaze - broken
-   python37Packages.caffe - Could not find OpenBLAS
-   python37Packages.dask-jobqueue - failed tests (network-related?)
-   python37Packages.datashader - unrelated test failures (e.g. `w ib-cTypeError: 'float' object is not iterable`)
[x] python37Packages.django-versatileimagefield
[x] python37Packages.dm-sonnet
[x] python37Packages.edward
[x] python37Packages.graph_nets
-   python37Packages.imbalanced-learn - errors encountered in tests (e.g. socket.gaierror: [Errno -2] Name or service not known)
[x] python37Packages.mask-rcnn
-   python37Packages.odo - broken 
-   python37Packages.optuna - Could not find OpenBLAS 
-   python37Packages.pelican - test errors - assert not out, out - test_custom_generation_works - pillow is a dep but pelican is up to date in nixpkgs so either the test failures are unrelated or it"'"s an issue upstream
-   python37Packages.persim - various test errors (e.g. "ValueError: Non-string object detected for the array ordering. Please pass in 'C', 'F', 'A', or 'K' instead")
-   python37Packages.psd-tools - Could not find a version that satisfies the requirement attrs>=19.2.0 (from psd-tools==1.8.35) (from versions: none)
-   python37Packages.pygbm - test errors (e.g. "TypeError: Failed in nopython mode pipeline (step: convert to parfors)")
[x] python37Packages.pymc3
-   python37Packages.pyro-ppl - broken - "Could not find a version that satisfies the requirement pyro-api>=0.1.1 (from pyro-ppl==1.1.0) (from versions: none)"
-   python37Packages.pytorchWithCuda - failed to build (?)
-   python37Packages.ripser - needs persim
-   python37Packages.rl-coach - broken 
-   python37Packages.scikit-tda - needs persim
-   python37Packages.streamz - errors during tests - "TypeError: __new__() got an unexpected keyword argument 'start'"
-   python37Packages.stumpy - errors during tests - "ValueError: tuple is not allowed for map key"
-   python37Packages.sunpy - errors during tests - "RuntimeError: unsupported data type" 
[x] python37Packages.tensorflow (python37Packages.tensorflow-build ,python37Packages.tensorflow-build_1 ,python37Packages.tensorflowWithoutCuda ,python37Packages.tensorflow_1)
-   python37Packages.tensorflow-bin (python37Packages.tensorflow-bin_1) - Could not find a version that satisfies the requirement tensorflow-estimator<1.15.0rc0,>=1.14.0rc0 (from tensorflow==1.14.0) (from versions: none)
[x] python37Packages.tensorflow_2 (python37Packages.tensorflow-build_2)
[x] python37Packages.tensorflow-probability
-   python37Packages.tensorflowWithCuda
[x] python37Packages.tflearn
-   python38Packages.apache-airflow - failed install tests - "sqlite3.OperationalError: no such table: log"
-   python38Packages.aplpy - same errors as python37 package
[x] python38Packages.batchgenerators
-   python38Packages.blaze - py37
-   python38Packages.caffe - py37
-   python38Packages.dask-jobqueue -py37
-   python38Packages.datashader - py37
-   python38Packages.django-raster - failing test - "celery.exceptions.InvalidTaskError: Task keyword arguments is not a mapping"
-   python38Packages.django-versatileimagefield 
"
-   python38Packages.imbalanced-learn - py37
-   python38Packages.odo - py37
-   python38Packages.pelican - py37
-   python38Packages.persim - py37
-   python38Packages.psd-tools - py37
-   python38Packages.pygbm - py37
-   python38Packages.pyro-ppl - py37
-   python38Packages.pytorchWithCuda - py37
-   python38Packages.ripser - py37
-   python38Packages.scikit-tda - py37
-   python38Packages.streamz - py37
-   vimiv - test failure - "ValueError: Namespace Gtk not available"
```
The only packages I couldn't verify were those depending on tensorflow, specifically pytorch.
The errors that I found did not seem to relate to pillow, as far as I could tell.

If somebody can verify the errors I saw with the tensorflow packages, I think that should cover everything after considering the unrelated errors noted for other python packages.

I'm not sure why these packages would have failed to build in @jonringer's `nixpkgs-review` execution, however.
