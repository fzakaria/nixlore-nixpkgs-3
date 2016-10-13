From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Thu, 13 Oct 2016 17:58:52 +0000
Message-ID: <19496.c253589559@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-253589559
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wanted this ever since I discovered @roconnor's dynamic-binding/object system[1][2], as seen in the wonderful `haskellPackages` infrastructure (from which I extracted the `makeExtensible` function).

The current solution isn't ideal, and the behavior clearly isn't what we'd like (as is evident in https://github.com/NixOS/nixpkgs/pull/18483).

```
# The way we currently override packages:
nixpkgs.config.packageOverrides = super: let self = super.pkgs; in
 rec {
   # ... overrides ...
 };
```

I believe this approach would be an improvement from both a UI and semantic point of view.

:+1: 

[1] http://r6.ca/blog/20140422T142911Z.html
[2] http://lists.science.uu.nl/pipermail/nix-dev/2014-May/013272.html
