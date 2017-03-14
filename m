From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Tue, 14 Mar 2017 13:53:26 +0000
Message-ID: <23855.c286427428@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-286427428
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `configparser` still uses an older approach to namespace packages:
```
from pkgutil import extend_path
__path__ = extend_path(__path__, __name__)

try:
    import pkg_resources
    pkg_resources.declare_namespace(__name__)
except ImportError:
    pass
```
Here it tries to declare, which is because `setup.py` has
```
    namespace_packages=['backports'],
```
Removing those extra lines (try...except) as well as the above fixes the importing for me.
