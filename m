From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonMetadataCheckHook: also check applications and non-pyproject packages
Date: Thu, 24 Dec 2026 15:39:03 +0000
Message-ID: <586294.c8038165781@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294#issuecomment-8038165781
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `mercurialFull` fails on `master` due to this check: https://hydra.nixos.org/job/nixpkgs/unstable/mercurialFull.x86_64-linux / https://hydra.nixos.org/build/358262339:

```
No package metadata was found for mercurial-full
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```

What would be the correct way to fix it?
