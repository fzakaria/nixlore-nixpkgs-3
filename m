From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moto: fix colliding dependencies
Date: Tue, 23 Jul 2019 22:19:18 +0000
Message-ID: <65316.c514404749@nixpkgs.nixlore.dev>
In-Reply-To: <65316@nixpkgs.nixlore.dev>
References: <65316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65316#issuecomment-514404749
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now working with Python3
```console
 λ  nix-shell --show-trace -E '(with import ./. {}; (python3.withPackages(ps: [ ps.moto ])).env)' --run 'python -c "import moto; print(moto)"'
<module 'moto' from '/nix/store/y2kcp67fhlv0nk9gqxp799qqjmdrfhmf-python3-3.7.4-env/lib/python3.7/site-packages/moto/__init__.py'>
```
It's still broken for Python2
```console
 λ  nix-shell --show-trace -E '(with import ./. {}; (python2.withPackages(ps: [ ps.moto ])).env)' --run 'python -c "import moto; print(moto)"'
these derivations will be built:
  /nix/store/cg7h5v4sbk88vqrf6lxi3zyf1qivngg7-python-2.7.16-env.drv
building '/nix/store/cg7h5v4sbk88vqrf6lxi3zyf1qivngg7-python-2.7.16-env.drv'...
collision between `/nix/store/0gjgi8l71ygbsp4gjxcnkr3bn4hlmq5k-python2.7-backports.ssl_match_hostname-3.7.0.1/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/4r37bkp7ply9vvggpxs3lspfa91djk3y-python2.7-backports.tempfile-1.0/lib/python2.7/site-packages/backports/__init__.py'
builder for '/nix/store/cg7h5v4sbk88vqrf6lxi3zyf1qivngg7-python-2.7.16-env.drv' failed with exit code 25
error: build of '/nix/store/cg7h5v4sbk88vqrf6lxi3zyf1qivngg7-python-2.7.16-env.drv' failed
```
