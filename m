From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:27:05 +0000
Message-ID: <24537.c290938198@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290938198
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use it in configuration.nix just fine, you just get collisions when using namespace packages in a Python 2.x environment.

Do you mean that it is fine to use with Python 3 and it should not be used only with Python 2?

> Shouldn't the two `__init__.py` files have the same contents, so perhaps we can ignore collisions if the contents of the files don't differ?

They may not be identical. For example, `/nix/store/12kp93bhx28ii1713p3xz9g0naz1hd3k-python2.7-configparser-3.5.0/lib/python2.7/site-packages/backports/__init__.py` is
```
# A Python "namespace package" http://www.python.org/dev/peps/pep-0382/
# This always goes inside of a namespace package's __init__.py

from pkgutil import extend_path
__path__ = extend_path(__path__, __name__)
```
and `/nix/store/nn8chrxk6dk2k6css8x7v171ry8kw6js-python2.7-backports.shutil_get_terminal_size-1.0.0/lib/python2.7/site-packages/backports/__init__.py` is just
```
pkgutil import extend_path
__path__ = extend_path(__path__, __name__)
```
