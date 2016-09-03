From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xapianBindings: 1.2.23 -> 1.4.0
Date: Sat, 03 Sep 2016 19:48:44 +0000
Message-ID: <18272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18272
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xapianBindings version is now directly tied to the input xapian version, to ensure that they're in synch.

Also, as of this version, sphinx is required to build documentation for the python bindings.

Unfortunately, this fails during sphinx-build with this message

> phinx-1.3.6/bin/sphinx-build -b html -d doctrees -c docs ./docs docs/html
>   File "/nix/store/44yfnh360zs4y9166nszxbax0s604ap3-python2.7-Sphinx-1.3.6/bin/sphinx-build", line 2
>     export PATH=/nix/store/hdny4a03ys50hh56k6z1w3z8sl0hf2ym-python-2.7.12/bin:/nix/store/44yfnh360zs4y9166nszxbax0s604ap3-python2.7-Sphinx-1.3.6/bin:/nix/store/rgg514gp6qgy6qr88937ia2g34qbhgr0-python2.7-docutils-0.12/bin:/nix/store/p5n1lbm3rs3d4bkpq249fg5rs2iw8kp2-python2.7-setuptools-26.1.1/bin:/nix/store/xf1iba7792l5y14l6zl1xvs9ya24mfd7-python2.7-Pygments-2.1.3/bin:/nix/store/ixjj1vbz38mk4sr78x8dv1llkk1prg0f-python2.7-Babel-2.3.4/bin${PATH:+:}$PATH
>               ^
> SyntaxError: invalid syntax

I'm inclined to disable python bindings for now, to get `sup` working again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18272
base-commit: dcaee875294106398ef15523087e35a9d3753066
