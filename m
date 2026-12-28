From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tomlkit: 0.15.2 -> 0.15.3
Date: Mon, 28 Dec 2026 21:22:27 +0000
Message-ID: <593327.c8164715571@nixpkgs.nixlore.dev>
In-Reply-To: <593327@nixpkgs.nixlore.dev>
References: <593327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593327#issuecomment-8164715571
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228212227.Rsgxkb2ga6WytPxrCujg94rBzcZLE5uUQuQ1aXbsCPk@z>

@dotlambda This could work without the fix in cattrs. The failures in python-attrs/cattrs#842 come from a tomlkit 0.15.3 regression with str subclasses, which is already fixed upstream but not released: python-poetry/tomlkit#726.

I tested that commit as a patch on 0.15.3 (aarch64-darwin, Python 3.14.11):
- cattrs with plain 0.15.3: test_tomlkit and test_tomlkit_converter fail, 985 pass
- cattrs with 0.15.3 + the patch: all 987 pass
- remarshal and tomlkit's own tests also pass with the patch

fetchpatch causes infinite recursion in the tomlkit package, so the patch would need to be vendored
