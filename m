From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Tue, 11 Apr 2017 20:52:52 +0000
Message-ID: <24805.c293396374@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293396374
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full default.nix
```
with import <nixpkgs> {};

(let cartopy = pkgs.pythonPackages.buildPythonPackage rec{
  name = "cartopy-${version}";
  version = "";

  src = pkgs.fetchurl{
  url = "mirror://pypi/c/cartopy/cartopy-0.11.0.tar.gz";
    sha256 = "85eb55d6ce16be5f7e745fcc2870b3fa7450db3a77899daade8b18711532be45";
  };
  doCheck = false;
  
  propagatedBuildInputs =  [ gcc pkgs.geos proj pythonPackages.numpy  pythonPackages.cffi pythonPackages.cython];
};
in python.buildEnv.override {
  extraLibs = [
    cartopy
    pkgs.geos
    proj
    pkgs.pythonPackages.pygments
    pkgs.pythonPackages.pyaml
    pkgs.pythonPackages.markdown
    pkgs.pythonPackages.numpy
    pkgs.pythonPackages.msgpack
    pkgs.pythonPackages.scipy
    pkgs.pythonPackages.tables
    pkgs.pythonPackages.sqlalchemy
    pkgs.pythonPackages.scikitlearn
    pkgs.pythonPackages.sympy
    pkgs.pythonPackages.pyqt4
    pkgs.pythonPackages.shapely
    pkgs.pythonPackages.pyshp
    pkgs.pythonPackages.tensorflowWithoutCuda
    pkgs.pythonPackages.gnureadline
    pkgs.pythonPackages.h5py
    pkgs.pythonPackages.pandas
    pkgs.pythonPackages.dask
    pkgs.pythonPackages.scrapy
    pkgs.pythonPackages.matplotlib
    pkgs.pythonPackages.statsmodels
    pkgs.pythonPackages.seaborn
    pkgs.pythonPackages.bokeh
    pkgs.pythonPackages.requests2
    pkgs.pythonPackages.jupyter
    pkgs.pythonPackages.ipython
    pkgs.pythonPackages.cffi
    pkgs.pythonPackages.imageio
    pkgs.theano
];
  ignoreCollisions = true;
}).env
```
