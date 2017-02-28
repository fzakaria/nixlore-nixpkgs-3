From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: add pyhepmc, graphviz; bump rootpy
Date: Tue, 28 Feb 2017 08:23:45 +0000
Message-ID: <23094.c282973690@nixpkgs.nixlore.dev>
In-Reply-To: <23094@nixpkgs.nixlore.dev>
References: <23094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23094#issuecomment-282973690
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @veprbl,

Here is the error from travis-ci (which is the same I got locally if A try to build this PR):

```
trying https://bitbucket.org/lukas_heinrich/pyhepmc/commits/325f89b7b72922e9add9ca9dd0f7ca4a6c83bf00/raw

output path ‘/nix/store/gfp9la8vwsbihdc5csdkm9hpxdv1hq3y-raw’ has sha256 hash ‘0rcx9hksd9aav0mycpycbwcgc7sy1hrkjyknn1y8ljspy31fg7id’ when ‘01msflk0zs7yvijqip1swykfw35g7f30628bsh9hhnk1bfyanf8b’ was expected

cannot build derivation ‘/nix/store/9q3c25hshkpia6cxjw6izw2i8l6assyq-python2.7-pyhepmc-0.5.0.drv’: 1 dependencies couldn't be built
```

Apparently, the hash of the patch you fetch for pyhepmc do not match.

This is quite strange because I can run:

```
$ nix-prefetch-url https://bitbucket.org/lukas_heinrich/pyhepmc/commits/325f89b7b72922e9add9ca9dd0f7ca4a6c83bf00/raw
downloading ‘https://bitbucket.org/lukas_heinrich/pyhepmc/commits/325f89b7b72922e9add9ca9dd0f7ca4a6c83bf00/raw’... [0/0 KiB, 0.0 KiB/s]
path is ‘/nix/store/gfp9la8vwsbihdc5csdkm9hpxdv1hq3y-raw’
01msflk0zs7yvijqip1swykfw35g7f30628bsh9hhnk1bfyanf8b
```

Did you have any trouble when building your derivation?
