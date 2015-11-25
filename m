From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: how to install scikitimage?
Date: Wed, 25 Nov 2015 11:26:07 +0000
Message-ID: <11260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11260
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-env -i -A nixpkgs.python27Packages.scikitlearn                                                                                                                                                           master
installing ‘python2.7-scikit-learn-0.17b1’
^Cerror: interrupted by the user
t% nix-env -i -A nixpkgs.python27Packages.scikitimage                                                                                                                                                           master
error: attribute ‘scikitimage’ in selection path ‘nixpkgs.python27Packages.scikitimage’ not found
```

```
pkgs/top-level/python-packages.nix
5544:      [ joblib matplotlib six scikitlearn decorator audioread samplerate ];
5557:    name = "scikits.samplerate-${version}";
16051:  scikitimage = buildPythonPackage rec {
16052:    name = "scikit-image-${version}";
16056:      url = "https://pypi.python.org/packages/source/s/scikit-image/${name}.tar.gz";
16066:      homepage = http://scikit-image.org;
16072:  scikitlearn = buildPythonPackage rec {
16073:    name = "scikit-learn-${version}";
16075:    disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
16078:      url = "https://github.com/scikit-learn/scikit-learn/archive/${version}.tar.gz";
16095:      homepage = http://scikit-learn.org;
```

In the python packages a variable scikitimage is defined, but why can't I install it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11260
