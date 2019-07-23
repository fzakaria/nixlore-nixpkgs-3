From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 21:26:31 +0000
Message-ID: <65287.c514390151@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514390151
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or if they are namespace packages, then they shouldn't be installing the `__init__.py` there altogether for python3, because they should be adhering to [PEP420](https://www.python.org/dev/peps/pep-0420/)

That seems to be the case:
```
$ cat /nix/store/0v89qm932fmifhib68nlimwzlzr6bnyq-python3.7-backports.tempfile-1.0/lib/python3.7/site-packages/backports/__init__.py
# See https://pypi.python.org/pypi/backports

from pkgutil import extend_path
__path__ = extend_path(__path__, __name__)
```

Taking another step back, for python3, this module shouldn't be needed as python3x will use the `tempfile` module
