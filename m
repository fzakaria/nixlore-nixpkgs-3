From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjsHEAD: unbreak
Date: Sat, 25 Feb 2017 07:55:21 +0000
Message-ID: <23133.c282468121@nixpkgs.nixlore.dev>
In-Reply-To: <23133@nixpkgs.nixlore.dev>
References: <23133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23133#issuecomment-282468121
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems broken on master due to quickcheck:
```
Configuring executable-path-0.0.3...
Dependency base >=3 && <5: using base-4.8.2.0
Dependency directory -any: using directory-1.2.2.0
Dependency filepath -any: using filepath-1.4.0.0
Dependency unix -any: using unix-2.7.1.0
Configuring QuickCheck-2.9.2...
Setup: At least the following dependencies are missing:
semigroups >=0.9
builder for ‘/nix/store/15z2kh44y0lqjbq6gh6ns8lvmhwd6z9j-QuickCheck-2.9.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0v21da6fal2rnzqgigmygd9xwh56p0hg-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0v21da6fal2rnzqgigmygd9xwh56p0hg-ghcjs-0.2.0.drv’ failed
```
