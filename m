From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Fri, 15 Jan 2021 13:45:20 +0000
Message-ID: <81482.c760950350@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-760950350
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same error message still happen for `qiskit` could this issue be re-open? Or should I create new one?
```
$ nix-build -E 'with import <nixpkgs> { }; python38.withPackages(ps: with ps; [ qiskit ])' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
these derivations will be built:
  /nix/store/ixskfqgis4dcdpshbvpisrc58s3vcpvx-python3-3.8.6-env.drv
building '/nix/store/ixskfqgis4dcdpshbvpisrc58s3vcpvx-python3-3.8.6-env.drv'...
collision between `/nix/store/dvrwcv11zj5maiv6h5nh90ghp9j1xnf6-python3.8-python-constraint-1.4.0/lib/python3.8/site-packages/examples/__pycache__/__init__.cpython-38.pyc' and `/nix/store/0d06l97hgw9yrn6z3bjxjxq987nfrbcx-python3.8-cvxpy-1.1.7/lib/python3.8/site-packages/examples/__pycache__/__init__.cpython-38.pyc'
builder for '/nix/store/ixskfqgis4dcdpshbvpisrc58s3vcpvx-python3-3.8.6-env.drv' failed with exit code 25
error: build of '/nix/store/ixskfqgis4dcdpshbvpisrc58s3vcpvx-python3-3.8.6-env.drv' failed
```
