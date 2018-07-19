From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Thu, 19 Jul 2018 12:12:14 +0000
Message-ID: <43755.c406254992@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406254992
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that does break the build:

```
Error compiling Cython file:
------------------------------------------------------------
...
from sage.libs.gmp.mpz cimport *
from sage.libs.flint.fmpz_poly cimport *
from sage.libs.flint.nmod_poly cimport *
from sage.libs.flint.ulong_extras cimport *

from cypari2.paridecl cimport (GEN, cgetg, t_POL, set_gel, gel, stoi, lg,
^
------------------------------------------------------------

sage/schemes/elliptic_curves/descent_two_isogeny.pyx:33:0: 'cypari2/paridecl/hyperellratpoints.pxd' not found
```

I'll figure out the details when I have more time.

Regarding the changes in general:

```
lib.fix' (lib.extends overrides (lib.extends packages (self: pkgs // {callPackage = pkgs.newScope self;})))
```

What does that do? I know what `lib.fix` is supposed to do, but I don't know about the rest.

```
sagePackages = callPackage ../applications/science/math/sage { };
```

Will this show up in search results?
