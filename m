From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install Twisted
Date: Thu, 09 Oct 2014 17:45:18 +0000
Message-ID: <4135.c58548357@nixpkgs.nixlore.dev>
In-Reply-To: <4135@nixpkgs.nixlore.dev>
References: <4135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4135#issuecomment-58548357
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need bz2 module available. This is how Nix works.

Try:

```
nix-shell -p python -p bz2 -p pythonPackages.pip
pip install twisted
```
