From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages: use fetchpypi
Date: Wed, 16 Nov 2016 17:52:59 +0000
Message-ID: <20481.patch.70b41ef707c8@nixpkgs.nixlore.dev>
In-Reply-To: <20481@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481/commits/70b41ef707c8559cdec1d5da829667c6893be339
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../support/fetchpypi/hashes.json             | 170 ++++++++
 .../support/fetchpypi/packages.txt            |  34 ++
 pkgs/top-level/python-packages.nix            | 378 +++++++-----------
 3 files changed, 341 insertions(+), 241 deletions(-)

diff --git a/pkgs/development/python-modules/support/fetchpypi/hashes.json b/pkgs/development/python-modules/support/fetchpypi/hashes.json
index 689e07b8af6d..17138d32374e 100644
--- a/pkgs/development/python-modules/support/fetchpypi/hashes.json
+++ b/pkgs/development/python-modules/support/fetchpypi/hashes.json
@@ -1,4 +1,99 @@
 {
+  "Cycler": {
+    "sha256": "cd7b2d1018258d7247a71425e9f26463dfb444d411c39569972f4ce586b0c9d8",
+    "url": "https://files.pythonhosted.org/packages/c2/4b/137dea450d6e1e3d474e1d873cd1d4f7d3beed7e0dc973b06e8e10d32488/cycler-0.10.0.tar.gz",
+    "version": "0.10.0"
+  },
+  "Cython": {
+    "sha256": "e0941455769335ec5afb17dee36dc3833b7edc2ae20a8ed5806c58215e4b6669",
+    "url": "https://files.pythonhosted.org/packages/2f/ae/0bb6ca970b949d97ca622641532d4a26395322172adaf645149ebef664eb/Cython-0.25.1.tar.gz",
+    "version": "0.25.1"
+  },
+  "DataShape": {
+    "sha256": "2356ea690c3cf003c1468a243a9063144235de45b080b3652de4f3d44e57d783",
+    "url": "https://files.pythonhosted.org/packages/a6/5b/95b2ed56b61e649b69c9a5b1ecb32ff0a5cd68b9f69f5aa7774540e6b444/datashape-0.5.2.tar.gz",
+    "version": "0.5.2"
+  },
+  "PySoundFile": {
+    "sha256": "72c3e23b7c9998460ec78176084ea101e3439596ab29df476bc8508708df84df",
+    "url": "https://files.pythonhosted.org/packages/51/4d/2c36a6e79d1128b649ab0c32b79365f92f6146ffeb2d4ba0d0c4573826d5/PySoundFile-0.8.1.tar.gz",
+    "version": "0.8.1"
+  },
+  "blaze": {
+    "sha256": "50a60c8d52c679a6a21d6c689841f032b5dbd6eb5a2ecfaf308aff57f4b7a19a",
+    "url": "https://files.pythonhosted.org/packages/a1/99/ec4fc29409d68d83a2138b190722f74d15ca1ca303b5c055171b22baa4c0/blaze-0.10.1.tar.gz",
+    "version": "0.10.1"
+  },
+  "cytoolz": {
+    "sha256": "2239890c8fe2da3eba82947c6a68cfa406e5a5045911c9ab3de8113462372629",
+    "url": "https://files.pythonhosted.org/packages/a3/68/c7f07c9087ec7c0c18fc1a7c6e253f2d4fc7acdd01aac4138f3e68b1e132/cytoolz-0.8.0.tar.gz",
+    "version": "0.8.0"
+  },
+  "dask": {
+    "sha256": "24e9c50181370761f8a0c82e233fa823a7eb9ae01de50ee73378fd46724f669e",
+    "url": "https://files.pythonhosted.org/packages/46/3e/d55cfe683faebe1464f182d4bacd36a496e5a53aa857794778d2c7a012dd/dask-0.12.0.tar.gz",
+    "version": "0.12.0"
+  },
+  "ipykernel": {
+    "sha256": "520c855c6652651c6796a3dd8bc89d533023ac65c5ccf812908187d6f0e461da",
+    "url": "https://files.pythonhosted.org/packages/23/7a/a82c599760efe61862154120fece1d877a18657cf9d9b5baf75da4931c8f/ipykernel-4.5.1.tar.gz",
+    "version": "4.5.1"
+  },
+  "ipyparallel": {
+    "sha256": "d99e760f1a136b1c402755a4ab51a8d7cb87c892cccadf641948a5e886c8a455",
+    "url": "https://files.pythonhosted.org/packages/e7/2f/ca9d68d3d9cf3594e2c53cf11227e67491572acd6f22d2bc910ae26af953/ipyparallel-5.2.0.tar.gz",
+    "version": "5.2.0"
+  },
+  "ipython": {
+    "sha256": "7ef4694e1345913182126b219aaa4a0047e191af414256da6772cf249571b961",
+    "url": "https://files.pythonhosted.org/packages/89/63/a9292f7cd9d0090a0f995e1167f3f17d5889dcbc9a175261719c513b9848/ipython-5.1.0.tar.gz",
+    "version": "5.1.0"
+  },
+  "ipython_genutils": {
+    "sha256": "3a0624a251a26463c9dfa0ffa635ec51c4265380980d9a50d65611c3c2bd82a6",
+    "url": "https://files.pythonhosted.org/packages/71/b7/a64c71578521606edbbce15151358598f3dfb72a3431763edc2baf19e71f/ipython_genutils-0.1.0.tar.gz",
+    "version": "0.1.0"
+  },
+  "ipywidgets": {
+    "sha256": "b50c722174f663043d4e45f58d1f3f29348b6e5a08aa1164e056b7101cd40413",
+    "url": "https://files.pythonhosted.org/packages/bf/94/ffe6166a50ea017cde0519bc822c860106acc73da84b4973dcec95800f4f/ipywidgets-6.0.0.beta2.tar.gz",
+    "version": "6.0.0.beta2"
+  },
+  "jupyter_client": {
+    "sha256": "c99a52fac2e5b7a3b714e9252ebf72cbf97536d556ae2b5082baccc3e5cd52ee",
+    "url": "https://files.pythonhosted.org/packages/88/03/d8e218721af0b084d4fda5e3bb89dc201505780f96ae060bf5e3e67c7707/jupyter_client-4.4.0.tar.gz",
+    "version": "4.4.0"
+  },
+  "jupyter_core": {
+    "sha256": "44ec837a53bebf4e937112d3f9ccf31fee4f8db3e406dd0dd4f0378a354bed9c",
+    "url": "https://files.pythonhosted.org/packages/56/41/6b29a0646af48ee7545b0b488b1b00aa3b01f6b4a8f19e3339640982a694/jupyter_core-4.2.0.tar.gz",
+    "version": "4.2.0"
+  },
+  "line_profiler": {
+    "sha256": "739f8ad0e4bcd0cb82e99afc09e00a0351234f6b3f0b1f7f0090a8a2fbbf8381",
+    "url": "https://files.pythonhosted.org/packages/65/48/61da8ca03e197bb57800c8839f403f2fb7bdf1cfe87fa62e0b35b683273c/line_profiler-2.0.tar.gz",
+    "version": "2.0"
+  },
+  "multipledispatch": {
+    "sha256": "bda6abb8188d9abb429bd17ed15bc7433f77f1b05a78cfff761711ed81daa7a2",
+    "url": "https://files.pythonhosted.org/packages/ec/70/4f8fd16e32033a7c78446659dc0bdbc71bec6db322cba0e2c1c8ba85d4ba/multipledispatch-0.4.9.tar.gz",
+    "version": "0.4.9"
+  },
+  "nbconvert": {
+    "sha256": "f7b5dd58164132851d6dbf66f25d804de6022c4fb40d8f4bab965014d6a22c2f",
+    "url": "https://files.pythonhosted.org/packages/48/ea/1fe38e9616c6b35e4f7c535c2fb62bed01b96df89fd07ec128518a0a46b1/nbconvert-5.0.0b1.tar.gz",
+    "version": "5.0.0b1"
+  },
+  "nbformat": {
+    "sha256": "dbf6c0ed0cb7c5a7184536368f1dd1ada2d48fd6f016e0f9e9b69236e28c0857",
+    "url": "https://files.pythonhosted.org/packages/c5/b5/f38ceeeac63e9b4d7d630151be8875beb3d4a86eba5b5ad9d3dbefadadea/nbformat-4.1.0.tar.gz",
+    "version": "4.1.0"
+  },
+  "nose-exclude": {
+    "sha256": "f78fa8b41eeb815f0486414f710f1eea0949e346cfb11d59ba6295ed69e84304",
+    "url": "https://files.pythonhosted.org/packages/63/cf/90c4be56bf11b7bc8801086d9445baf731aa36b8e8fc5791731e8e604dcd/nose-exclude-0.5.0.tar.gz",
+    "version": "0.5.0"
+  },
   "notebook": {
     "sha256": "39a9603d3fe88b60de2903680c965cf643acf2c16fb2c6bac1d905e1042b5851",
     "url": "https://files.pythonhosted.org/packages/81/a1/20af1a3ea6090343b029d31f882c7e4c061133e0c25808835b1b59a187f8/notebook-4.2.3.tar.gz",
@@ -9,9 +104,84 @@
     "url": "https://files.pythonhosted.org/packages/16/f5/b432f028134dd30cfbf6f21b8264a9938e5e0f75204e72453af08d67eb0b/numpy-1.11.2.tar.gz",
     "version": "1.11.2"
   },
+  "numtraits": {
+    "sha256": "2fca9a6c9334f7358ef1a3e2e64ccaa6a479fc99fc096910e0d5fbe8edcdfd7e",
+    "url": "https://files.pythonhosted.org/packages/5b/5e/53a2bc57030f611ae48ab3df7410eb6bce2e666b566f4b8809f1468f4161/numtraits-0.2.tar.gz",
+    "version": "0.2"
+  },
+  "odo": {
+    "sha256": "e892ffe58e87d6b1c12838c4ab252bd0ae8c0ec43e5179409309ded4929905d6",
+    "url": "https://files.pythonhosted.org/packages/a0/b6/8cacdb1906fc293816c89879b17902729454d102799e5171c54439006f80/odo-0.5.0.tar.gz",
+    "version": "0.5.0"
+  },
+  "pandas": {
+    "sha256": "2509feaeda72fce03675e2eccd2284bb1cadb6a0737008a5e741fe2431d47421",
+    "url": "https://files.pythonhosted.org/packages/0b/9c/20a36af2016a9554378ebad2c69f63fd87bd0cc612eeed068fab656ec661/pandas-0.19.1.tar.gz",
+    "version": "0.19.1"
+  },
+  "pyFFTW": {
+    "sha256": "739b436b7c0aeddf99a48749380260364d2dc027cf1d5f63dafb5f50068ede1a",
+    "url": "https://files.pythonhosted.org/packages/c2/2e/b25edc6960fc837e915eb1b38e5f0e3013e32e90aff14a1d0f4556b3d145/pyFFTW-0.10.4.tar.gz",
+    "version": "0.10.4"
+  },
+  "qtconsole": {
+    "sha256": "25ec7d345528b3e8f3c91be349dd3c699755f206dc4b6ec668e2e5dd60ea18ef",
+    "url": "https://files.pythonhosted.org/packages/2b/94/ed3d11ab0ceac135f22fe418a9d5f99c4a071f74b5bd46c4f2ede65eafb1/qtconsole-4.2.1.tar.gz",
+    "version": "4.2.1"
+  },
+  "scikit-learn": {
+    "sha256": "1eddfc27bb37597a5d514de1299981758e660e0af56981c0bfdf462c9568a60c",
+    "url": "https://files.pythonhosted.org/packages/f1/dc/5fb2834511eef6f86e17b6ec41c0c7a60733f79633827e75aaa55029a9fa/scikit-learn-0.18.1.tar.gz",
+    "version": "0.18.1"
+  },
   "scipy": {
     "sha256": "8ab6e9c808bf2fb3e8576cd8cf07226d9cdc18b012c06d9708429a821ac6634e",
     "url": "https://files.pythonhosted.org/packages/22/41/b1538a75309ae4913cdbbdc8d1cc54cae6d37981d2759532c1aa37a41121/scipy-0.18.1.tar.gz",
     "version": "0.18.1"
+  },
+  "seaborn": {
+    "sha256": "fa274344b1ee72f723bab751c40a5c671801d47a29ee9b5e69fcf63a18ce5c5d",
+    "url": "https://files.pythonhosted.org/packages/ed/dc/f168ff9db34f8c03c568987b4f81603cd3df40dd8043722d526026381a91/seaborn-0.7.1.tar.gz",
+    "version": "0.7.1"
+  },
+  "sounddevice": {
+    "sha256": "bd0a24d59bcadb291c686bcf218bf597364f00073b9e47f74e0503bc0a8dd53f",
+    "url": "https://files.pythonhosted.org/packages/a6/26/1dc5fa096a1608b1c2c46684e8177ed8225cb8010523e25cac29fa2b9612/sounddevice-0.3.5.tar.gz",
+    "version": "0.3.5"
+  },
+  "statsmodels": {
+    "sha256": "7ae9a016beccd8f1c9d22bb0b5d9ffb23ff8013125da5b205684a5fc4e14c65c",
+    "url": "https://files.pythonhosted.org/packages/c8/0a/71ea3dbc6fd712e18123a9e513066c8f5e19dbcabc49b5ba7ab07c97ea29/statsmodels-0.8.0rc1.tar.gz",
+    "version": "0.8.0rc1"
+  },
+  "tabulate": {
+    "sha256": "83a0b8e17c09f012090a50e1e97ae897300a72b35e0c86c0b53d3bd2ae86d8c6",
+    "url": "https://files.pythonhosted.org/packages/1c/a1/3367581782ce79b727954f7aa5d29e6a439dc2490a9ac0e7ea0a7115435d/tabulate-0.7.7.tar.gz",
+    "version": "0.7.7"
+  },
+  "toolz": {
+    "sha256": "e8451af61face57b7c5d09e71c0d27b8005f001ead56e9fdf470417e5cc6d479",
+    "url": "https://files.pythonhosted.org/packages/9e/b0/47e994b3b370087d388d2bb9dfc97c7e901b801265ccd1e8e9fd16eda1b8/toolz-0.8.0.tar.gz",
+    "version": "0.8.0"
+  },
+  "traitlets": {
+    "sha256": "ba8c94323ccbe8fd792e45d8efe8c95d3e0744cc8c085295b607552ab573724c",
+    "url": "https://files.pythonhosted.org/packages/b1/d6/5b5aa6d5c474691909b91493da1e8972e309c9f01ecfe4aeafd272eb3234/traitlets-4.3.1.tar.gz",
+    "version": "4.3.1"
+  },
+  "twine": {
+    "sha256": "68b663691a947b844f92853c992d42bb68b6333bffc9ab7f661346b001c1da82",
+    "url": "https://files.pythonhosted.org/packages/e4/fc/735c94592f63ac511bd694019910bf484bb38c7ae874b2726d3aca82f897/twine-1.8.1.tar.gz",
+    "version": "1.8.1"
+  },
+  "widgetsnbextension": {
+    "sha256": "04e9271522bb640f404229df7cd00387beedc090a26eaffbf1e47f4b04852485",
+    "url": "https://files.pythonhosted.org/packages/cb/e1/b2ae8636f12c049aebcc9798e824d5689cb8319b7f229ae1ef4ddf3032b4/widgetsnbextension-2.0.0b2.tar.gz",
+    "version": "2.0.0b2"
+  },
+  "xarray": {
+    "sha256": "4da06e38baea65c51347ba0770db416ebf003dbad5637215d2b25b191f2be1fb",
+    "url": "https://files.pythonhosted.org/packages/6a/be/484dacd98f21506961bf67fd5b0dc62a128869e6a1f9716266e846aa6a82/xarray-0.8.2.tar.gz",
+    "version": "0.8.2"
   }
 }
\ No newline at end of file
diff --git a/pkgs/development/python-modules/support/fetchpypi/packages.txt b/pkgs/development/python-modules/support/fetchpypi/packages.txt
index 9e42136f424d..244af273244d 100644
--- a/pkgs/development/python-modules/support/fetchpypi/packages.txt
+++ b/pkgs/development/python-modules/support/fetchpypi/packages.txt
@@ -1,3 +1,37 @@
+blaze
+Cycler
+Cython
+cytoolz
+dask
+DataShape
+ipykernel
+ipyparallel
+ipython
+ipython_genutils
+ipywidgets
+jupyter_client
+jupyter_core
+line_profiler
+multipledispatch
+nbconvert
+nbformat
+nose-exclude
 notebook
 numpy
+numtraits
+odo
+pandas
+PySoundFile
+pyFFTW
+qtconsole
+scikit-learn
 scipy
+seaborn
+sounddevice
+statsmodels
+tabulate
+traitlets
+toolz
+twine
+widgetsnbextension
+xarray
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e57e13b05bac..d0d36c373080 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2458,13 +2458,10 @@ in {
   };
 
   cycler = buildPythonPackage rec {
-    name = "cycler-${version}";
-    version = "0.10.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/C/Cycler/${name}.tar.gz";
-      sha256 = "cd7b2d1018258d7247a71425e9f26463dfb444d411c39569972f4ce586b0c9d8";
-    };
+    pname = "Cycler";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ coverage nose ];
     propagatedBuildInputs = with self; [ six ];
@@ -2735,13 +2732,10 @@ in {
   };
 
   blaze = buildPythonPackage rec {
-    name = "blaze-${version}";
-    version = "0.11.0";
-
-    src = pkgs.fetchurl {
-      url = "https://github.com/blaze/blaze/archive/${version}.tar.gz";
-      sha256 = "07zrrxkmdqk84xvdmp29859zcfzlpx5pz6g62l28nqp6n6a7yq9a";
-    };
+    pname = "blaze";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [
@@ -4227,22 +4221,15 @@ in {
   };
 
   cython = buildPythonPackage rec {
-    name = "Cython-${version}";
-    version = "0.24.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/C/Cython/${name}.tar.gz";
-      sha256 = "84808fda00508757928e1feadcf41c9f78e9a9b7167b6649ab0933b76f75e7b9";
-    };
+    pname = "Cython";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pkgs.pkgconfig pkgs.gdb ];
     # For testing
     nativeBuildInputs = with self; [ numpy pkgs.ncurses ];
 
-    # cython's testsuite requires npy_isinf to return sign of the infinity, but
-    # a C99 conformant is only required to return a non zero value
-    patches = [ ../development/python-modules/cython_test.patch ];
-
     # cython's testsuite is not working very well with libc++
     # We are however optimistic about things outside of testsuite still working
     checkPhase = ''
@@ -4261,13 +4248,10 @@ in {
   };
 
   cytoolz = buildPythonPackage rec {
-    name = "cytoolz-${version}";
-    version = "0.8.0";
-
-    src = pkgs.fetchurl{
-      url = "mirror://pypi/c/cytoolz/cytoolz-${version}.tar.gz";
-      sha256 = "2239890c8fe2da3eba82947c6a68cfa406e5a5045911c9ab3de8113462372629";
-    };
+    pname = "cytoolz";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     # Extension types
     disabled = isPyPy;
@@ -5360,13 +5344,10 @@ in {
   });
 
   dask = buildPythonPackage rec {
-    name = "dask-${version}";
-    version = "0.11.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/d/dask/${name}.tar.gz";
-      sha256 = "ef32490c0b156584a71576dccec4dfe550a0cd81a9c131a4ee2e43c241b601c3";
-    };
+    pname = "dask";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [ cloudpickle  numpy toolz dill pandas partd ];
@@ -5556,13 +5537,10 @@ in {
   };
 
   datashape = buildPythonPackage rec {
-    name = "datashape-${version}";
-    version = "0.5.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/D/DataShape/${name}.tar.gz";
-      sha256 = "2356ea690c3cf003c1468a243a9063144235de45b080b3652de4f3d44e57d783";
-    };
+    pname = "DataShape";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest mock ];
     propagatedBuildInputs = with self; [ numpy multipledispatch dateutil ];
@@ -12733,13 +12711,10 @@ in {
   };
 
   ipykernel = buildPythonPackage rec {
-    version = "4.5.1";
-    name = "ipykernel-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/ipykernel/${name}.tar.gz";
-      sha256 = "520c855c6652651c6796a3dd8bc89d533023ac65c5ccf812908187d6f0e461da";
-    };
+    pname = "ipykernel";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ] ++ optionals isPy27 [mock];
     propagatedBuildInputs = with self; [
@@ -12763,13 +12738,10 @@ in {
   };
 
   ipyparallel = buildPythonPackage rec {
-    version = "5.2.0";
-    name = "ipyparallel-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/ipyparallel/${name}.tar.gz";
-      sha256 = "d99e760f1a136b1c402755a4ab51a8d7cb87c892cccadf641948a5e886c8a455";
-    };
+    pname = "ipyparallel";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
 
@@ -12789,13 +12761,10 @@ in {
   };
 
   ipython = buildPythonPackage rec {
-    version = "5.1.0";
-    name = "ipython-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/ipython/${name}.tar.gz";
-      sha256 = "7ef4694e1345913182126b219aaa4a0047e191af414256da6772cf249571b961";
-    };
+    pname = "ipython";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
       substituteInPlace setup.py --replace "'gnureadline'" " "
@@ -12824,13 +12793,10 @@ in {
   };
 
   ipython_genutils = buildPythonPackage rec {
-    version = "0.1.0";
-    name = "ipython_genutils-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/ipython_genutils/${name}.tar.gz";
-      sha256 = "3a0624a251a26463c9dfa0ffa635ec51c4265380980d9a50d65611c3c2bd82a6";
-    };
+    pname = "ipython_genutils";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     LC_ALL = "en_US.UTF-8";
     buildInputs = with self; [ nose pkgs.glibcLocales ];
@@ -12847,15 +12813,11 @@ in {
     };
   };
 
-
   ipywidgets = buildPythonPackage rec {
-    version = "5.2.2";
-    name = "ipywidgets-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/i/ipywidgets/${name}.tar.gz";
-      sha256 = "baf6098f054dd5eacc2934b8ea3bef908b81ca8660d839f1f940255a72c660d2";
-    };
+    pname = "ipywidgets";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [ipython ipykernel traitlets notebook widgetsnbextension ];
@@ -13152,13 +13114,10 @@ in {
   };
 
   jupyter_client = buildPythonPackage rec {
-    version = "4.4.0";
-    name = "jupyter_client-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/j/jupyter_client/${name}.tar.gz";
-      sha256 = "c99a52fac2e5b7a3b714e9252ebf72cbf97536d556ae2b5082baccc3e5cd52ee";
-    };
+    pname = "jupyter_client";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [traitlets jupyter_core pyzmq] ++ optional isPyPy py;
@@ -13179,13 +13138,10 @@ in {
   };
 
   jupyter_core = buildPythonPackage rec {
-    version = "4.2.0";
-    name = "jupyter_core-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/j/jupyter_core/${name}.tar.gz";
-      sha256 = "44ec837a53bebf4e937112d3f9ccf31fee4f8db3e406dd0dd4f0378a354bed9c";
-    };
+    pname = "jupyter_core";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest mock ];
     propagatedBuildInputs = with self; [ ipython traitlets];
@@ -13558,13 +13514,10 @@ in {
   };
 
   line_profiler = buildPythonPackage rec{
-    version = "1.0";
-    name = "line_profiler-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/l/line_profiler/${name}.tar.gz";
-      sha256 = "a9e0c9ffa814f1215107c86c890afa8e63bec5a37d951f6f9d3668c1df2b1900";
-    };
+    pname = "line_profiler";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ cython ];
 
@@ -14659,13 +14612,10 @@ in {
   };
 
   multipledispatch = buildPythonPackage rec {
-    name = "multipledispatch-${version}";
-    version = "0.4.8";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/m/multipledispatch/${name}.tar.gz";
-      sha256 = "07d41fb3ed25e8424536e48a8566f88a0f9926ca4b6174bff6aa16c98251b92e";
-    };
+    pname = "multipledispatch";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     meta = {
       homepage = http://github.com/mrocklin/multipledispatch/;
@@ -15116,13 +15066,10 @@ in {
   };
 
   nbconvert = buildPythonPackage rec {
-    version = "4.2.0";
-    name = "nbconvert-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/nbconvert/${name}.tar.gz";
-      sha256 = "1ik3k1s8dnqcc6hcrzi1wwy6f5kxfz8rnyahvpy984kl49snv52m";
-    };
+    pname = "nbconvert";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [nose ipykernel ];
 
@@ -15144,13 +15091,10 @@ in {
   };
 
   nbformat = buildPythonPackage rec {
-    version = "4.0.1";
-    name = "nbformat-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/nbformat/${name}.tar.gz";
-      sha256 = "5261c957589b9dfcd387c338d59375162ba9ca82c69e378961a1f4e641285db5";
-    };
+    pname = "nbformat";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [ipython_genutils traitlets jsonschema jupyter_core];
@@ -15475,13 +15419,10 @@ in {
   };
 
   nose-exclude = buildPythonPackage rec {
-    name = "nose-exclude-${version}";
-    version = "0.4.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/nose-exclude/${name}.tar.gz";
-      sha256 = "44466a9bcb56d2e568750f91504d1278c74eabb259a305b06e975b87b51635da";
-    };
+    pname = "nose-exclude";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     propagatedBuildInputs = with self; [ nose ];
 
@@ -15863,13 +15804,10 @@ in {
   };
 
   numtraits = buildPythonPackage rec {
-    name = "numtraits-${version}";
-    version = "0.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/n/numtraits/${name}.tar.gz";
-      sha256 = "2fca9a6c9334f7358ef1a3e2e64ccaa6a479fc99fc096910e0d5fbe8edcdfd7e";
-    };
+    pname = "numtraits";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [ numpy traitlets];
@@ -16121,13 +16059,10 @@ in {
   };
 
   odo = buildPythonPackage rec {
-    name = "odo-${version}";
-    version= "0.5.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/odo/${name}.tar.gz";
-      sha256 = "1mh5k69d9ph9jd07jl9yqh78rbnh5cjspi1q530v3ml7ivjzz4p8";
-    };
+    pname = "odo";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [ datashape numpy pandas toolz multipledispatch networkx ];
@@ -17641,13 +17576,10 @@ in {
     inherit (pkgs.stdenv.lib) optional optionalString;
     inherit (pkgs.stdenv) isDarwin;
   in buildPythonPackage rec {
-    name = "pandas-${version}";
-    version = "0.19.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pandas/${name}.tar.gz";
-      sha256 = "2509feaeda72fce03675e2eccd2284bb1cadb6a0737008a5e741fe2431d47421";
-    };
+    pname = "pandas";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     LC_ALL = "en_US.UTF-8";
     buildInputs = with self; [ nose pkgs.glibcLocales ] ++ optional isDarwin pkgs.libcxx;
@@ -18571,13 +18503,10 @@ in {
   };
 
   pysoundfile = buildPythonPackage rec {
-    name = "pysoundfile-${version}";
-    version = "0.8.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/P/PySoundFile/PySoundFile-${version}.tar.gz";
-      sha256 = "72c3e23b7c9998460ec78176084ea101e3439596ab29df476bc8508708df84df";
-    };
+    pname = "PySoundFile";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [ numpy pkgs.libsndfile cffi ];
@@ -19841,13 +19770,10 @@ in {
   };
 
   pyfftw = buildPythonPackage rec {
-    name = "pyfftw-${version}";
-    version = "0.10.4";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pyFFTW/pyFFTW-${version}.tar.gz";
-      sha256 = "739b436b7c0aeddf99a48749380260364d2dc027cf1d5f63dafb5f50068ede1a";
-    };
+    pname = "pyFFTW";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = [ pkgs.fftw pkgs.fftwFloat pkgs.fftwLongDouble];
 
@@ -21742,13 +21668,10 @@ in {
   };
 
   qtconsole = buildPythonPackage rec {
-    version = "4.2.1";
-    name = "qtconsole-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/q/qtconsole/${name}.tar.gz";
-      sha256 = "1vqqx9hdvrg2d336wjyw0vr5b5v97kflkqqvr7ryicr8als7vv15";
-    };
+    pname = "qtconsole";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ] ++ optionals isPy27 [mock];
     propagatedBuildInputs = with self; [traitlets jupyter_core jupyter_client pygments ipykernel pyqt4];
@@ -22728,14 +22651,12 @@ in {
 
 
   scikitlearn = buildPythonPackage rec {
-    name = "scikit-learn-${version}";
-    version = "0.18";
-    disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
+    pname = "scikit-learn";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/s/scikit-learn/${name}.tar.gz";
-      sha256 = "240009789d6495240b332e059cbd2499f4d2981c93873983c9e1d5189f90315f";
-    };
+    disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
 
     buildInputs = with self; [ nose pillow pkgs.gfortran pkgs.glibcLocales ];
     propagatedBuildInputs = with self; [ numpy scipy numpy.blas ];
@@ -22775,11 +22696,10 @@ in {
   };
 
   seaborn = buildPythonPackage rec {
-    name = "seaborn-0.7.1";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/s/seaborn/${name}.tar.gz";
-      sha256 = "0pawrqc3mxpwd5g9pvi9gba02637bh5c8ldpp8izfwpfn52469zs";
-    };
+    pname = "seaborn";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [ pandas matplotlib ];
@@ -23272,13 +23192,10 @@ in {
   };
 
   sounddevice = buildPythonPackage rec {
-    name = "sounddevice-${version}";
-    version = "0.3.4";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/s/sounddevice/${name}.tar.gz";
-      sha256 = "f6c4120357c1458b23bd0d466c66808efdefad397bf97b1162600d079d4665ae";
-    };
+    pname = "sounddevice";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     propagatedBuildInputs = with self; [ cffi numpy pkgs.portaudio ];
 
@@ -24373,13 +24290,10 @@ in {
   };
 
   statsmodels = buildPythonPackage rec {
-    name = "statsmodels-${version}";
-    version = "0.6.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/s/statsmodels/${name}.tar.gz";
-      sha256 = "be4e44374aec9e848b73e5a230dee190ac0c4519e1d40f69a5813190b13ec676";
-    };
+    pname = "statsmodels";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
     propagatedBuildInputs = with self; [numpy scipy pandas patsy cython matplotlib];
@@ -24651,13 +24565,10 @@ in {
   };
 
   tabulate = buildPythonPackage rec {
-    version = "0.7.5";
-    name = "tabulate-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/tabulate/${name}.tar.gz";
-      sha256 = "9071aacbd97a9a915096c1aaf0dc684ac2672904cd876db5904085d6dac9810e";
-    };
+    pname = "tabulate";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
 
@@ -24952,13 +24863,10 @@ in {
   };
 
   traitlets = buildPythonPackage rec {
-    version = "4.3.1";
-    name = "traitlets-${version}";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/traitlets/${name}.tar.gz";
-      sha256 = "ba8c94323ccbe8fd792e45d8efe8c95d3e0744cc8c085295b607552ab573724c";
-    };
+    pname = "traitlets";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     LC_ALL = "en_US.UTF-8";
 
@@ -25103,13 +25011,10 @@ in {
   };
 
   toolz = buildPythonPackage rec{
-    name = "toolz-${version}";
-    version = "0.8.0";
-
-    src = pkgs.fetchurl{
-      url = "mirror://pypi/t/toolz/toolz-${version}.tar.gz";
-      sha256 = "e8451af61face57b7c5d09e71c0d27b8005f001ead56e9fdf470417e5cc6d479";
-    };
+    pname = "toolz";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ nose ];
 
@@ -25404,13 +25309,10 @@ in {
   };
 
   twine = buildPythonPackage rec {
-    name = "twine-${version}";
-    version = "1.8.1";
-
-    src = pkgs.fetchurl {
-      url    = "mirror://pypi/t/twine/${name}.tar.gz";
-      sha256 = "68b663691a947b844f92853c992d42bb68b6333bffc9ab7f661346b001c1da82";
-    };
+    pname = "twine";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     propagatedBuildInputs = with self; [ clint pkginfo requests2 requests_toolbelt ];
 
@@ -26189,13 +26091,10 @@ in {
   };
 
   widgetsnbextension = buildPythonPackage rec {
-    name = "widgetsnbextension-${version}";
-    version = "1.2.6";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/w/widgetsnbextension/${name}.tar.gz";
-      sha256 = "c618cfb32978c9517caf0b4ef3aec312f8dd138577745e7b0d4abfcc7315ce51";
-    };
+    pname = "widgetsnbextension";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     propagatedBuildInputs = with self; [ notebook ];
 
@@ -26348,13 +26247,10 @@ in {
   });
 
   xarray = buildPythonPackage rec {
-    name = "xarray-${version}";
-    version = "0.8.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/x/xarray/${name}.tar.gz";
-      sha256 = "4da06e38baea65c51347ba0770db416ebf003dbad5637215d2b25b191f2be1fb";
-    };
+    pname = "xarray";
+    name = "${pname}-${version}";
+    src = fetchpypi pname;
+    version = src.meta.version;
 
     buildInputs = with self; [ pytest ];
     propagatedBuildInputs = with self; [numpy pandas];
