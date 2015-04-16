From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 13:53:29 +0000
Message-ID: <6772.c93739691@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93739691
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm running numpy 1.8.2 with your patch on python 3.4 against current nixpkgs HEAD and its segfaulting for me. But no openblas makes everything a lot slower so that's bad :(

```
>>> import numpy as np
>>> np.__config__.openblas_info
{'library_dirs': ['/nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib'], 'libraries': ['openblas', 'openblas'], 'language': 'f77'}
>>> x = np.ones((2,3)); y = np.ones((3,4)); np.dot(x,y)
Segmentation fault
```
