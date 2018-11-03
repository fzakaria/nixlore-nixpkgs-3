From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] pythonPackages.google-cloud-*: init all 37 modules
Date: Sat, 03 Nov 2018 13:37:48 +0000
Message-ID: <49657.c435588637@nixpkgs.nixlore.dev>
In-Reply-To: <49657@nixpkgs.nixlore.dev>
References: <49657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49657#issuecomment-435588637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. the naming guideline is to use [normalized names](https://www.python.org/dev/peps/pep-0503/#normalized-names), but many don't follow it.
2. That we indeed cannot automate yet.

For Haskell we generate a whole package set in one file, and then have a file with overrides per Haskell/GHC version. This is something that was discussed in the past as well for Python. In the end, I gave up on that direction. For Haskell we base our package sets on the curated Stackage sets. For Python, such sets don't exist so we need to resolve a stable set first. When resolving, we need to consider all Python versions and platforms. Unfortunately, it is not possible to retrieve PyPI at a certain state, making it even harder to resolve. Now, these problems can be resolved, one by one.

What I was thinking of now was maybe a `generated.nix` and `default.nix` file per package, but I am not sure whether it is worth making this change.
