From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] c-blosc2: 3.5.0 -> 3.9.2, python3Packages.blosc2: 4.14.1 -> 4.17.0
Date: Sun, 20 Dec 2026 19:26:31 +0000
Message-ID: <591727.c7893043628@nixpkgs.nixlore.dev>
In-Reply-To: <591727@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727#issuecomment-7893043628
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the build of the _direct_ dependencies of `python3Packages.blosc2` and `c-blosc2`. Reached that list of packages with:

```
git grep -l c-blosc2 pkgs/by-name/*/*/package.nix | cut -d/ -f4
```

And:

```
git grep -l blosc2 pkgs/development/python-modules/*/default.nix | awk -F/ '{print "python3Packages."$4}'
```
