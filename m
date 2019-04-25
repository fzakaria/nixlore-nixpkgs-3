From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ColanderAlchemy: fix build by pinning to colander 1.6.0
Date: Thu, 25 Apr 2019 09:48:05 +0000
Message-ID: <59975.c486604757@nixpkgs.nixlore.dev>
In-Reply-To: <59975@nixpkgs.nixlore.dev>
References: <59975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59975#issuecomment-486604757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest is special in that it's usually only in `checkInputs`, which is fine. With regards to Django, that's not ideal either.
However, I assume that depending on both, colander and ColanderAlchemy, is quite common.
I think we should set something like
```nix
meta.broken = lib.versionAtLeast colander.version "1.7.0";
```
and let people override the colander version themselves using `packageOverrides`.
