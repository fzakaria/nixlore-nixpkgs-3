From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.8.3 -> 2.2.0
Date: Wed, 23 Oct 2019 08:13:06 +0000
Message-ID: <71601.c545324966@nixpkgs.nixlore.dev>
In-Reply-To: <71601@nixpkgs.nixlore.dev>
References: <71601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71601#issuecomment-545324966
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could some please take the duty of running

```bash
nix-shell -p nix-review --run 'nix-review pr 71601
```

This includes building pretty much the whole Haskell ecosystem due to the extensive usage of Sphinx for documentation.

I expect quite a few builds to break as Sphinx has changed some defaults, e.g. the name of the documentation index page (contents.rst vs. index.rst) and not all packages may have that configured properly in their `conf.py`.
