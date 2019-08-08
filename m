From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Thu, 08 Aug 2019 15:26:25 +0000
Message-ID: <64321.c519566881@nixpkgs.nixlore.dev>
In-Reply-To: <64321@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#issuecomment-519566881
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a missing numpy dependency:
```
$ cnvkit.py 
Traceback (most recent call last):
  File "/nix/store/yg84ycby64dwgw3pznqvyrinvdfbyx5j-python2.7-CNVkit-0.9.6/bin/.cnvkit.py-wrapped", line 9, in <module>
    from cnvlib import commands
  File "/nix/store/yg84ycby64dwgw3pznqvyrinvdfbyx5j-python2.7-CNVkit-0.9.6/lib/python2.7/site-packages/cnvlib/__init__.py", line 1, in <module>
    from skgenome.tabio import write
  File "/nix/store/yg84ycby64dwgw3pznqvyrinvdfbyx5j-python2.7-CNVkit-0.9.6/lib/python2.7/site-packages/skgenome/__init__.py", line 1, in <module>
    from . import tabio
  File "/nix/store/yg84ycby64dwgw3pznqvyrinvdfbyx5j-python2.7-CNVkit-0.9.6/lib/python2.7/site-packages/skgenome/tabio/__init__.py", line 13, in <module>
    import pandas as pd
  File "/nix/store/qh3j9z3hb7jvxclbgl1rzs95wg289v5a-python2.7-pandas-0.24.2/lib/python2.7/site-packages/pandas/__init__.py", line 19, in <module>
    "Missing required dependencies {0}".format(missing_dependencies))
ImportError: Missing required dependencies ['numpy']
```
Also commit messages in our convention should contain the full attribute name: `pythonPackages.pomegranate`, `pythonPackages.pyfaidx`, `pythonPackages.cnvkit` instead of just `pomegranate`, `pyfaidx`, `CNVkit`
