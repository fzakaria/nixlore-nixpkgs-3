From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Thu, 19 Nov 2015 10:32:08 +0000
Message-ID: <2412.c158017417@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-158017417
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wheels PR now reports errors if packages conflict, but setuptools namespaces support is still broken. To reproduce:

```
nix-shell -p pythonPackages.logilab-constraint -I /home/ielectric/dev --command "python -c 'import logilab.common'" --pure
```
