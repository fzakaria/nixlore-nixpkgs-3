From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: collisions with backports namespace package
Date: Wed, 01 Feb 2017 14:07:29 +0000
Message-ID: <22319.c276665467@nixpkgs.nixlore.dev>
In-Reply-To: <22319@nixpkgs.nixlore.dev>
References: <22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22319#issuecomment-276665467
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -E '((import <nixpkgs> {}).python.withPackages (ps: [ps.backports_ssl_match_hostname ps.backports_shutil_get_terminal_size]))'
these derivations will be built:
  /nix/store/cp5p81j8mk94jhjy55q6aip67vld3qxi-python-2.7.13-env.drv
building path(s) ‘/nix/store/wdh53zgsjfcw9zscy6mw9iq01cgwcgsb-python-2.7.13-env’
collision between `/nix/store/qr9rrhalxbi1x914xj0hh9y73sfn1p3l-python2.7-backports.ssl_match_hostname-3.5.0.1/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/lazj5zfz9ysbadlrjwnzj4aa1znff7ff-python2.7-backports.shutil_get_terminal_size-1.0.0/lib/python2.7/site-packages/backports/__init__.py'
builder for ‘/nix/store/cp5p81j8mk94jhjy55q6aip67vld3qxi-python-2.7.13-env.drv’ failed with exit code 25
error: build of ‘/nix/store/cp5p81j8mk94jhjy55q6aip67vld3qxi-python-2.7.13-env.drv’ failed
```
