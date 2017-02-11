From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 17:36:35 +0000
Message-ID: <22668.c279162175@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279162175
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'm misunderstanding something here. I always thought `overrideAttrs` would override the inputs how the package is called?

As in:

```nix
{ stdenv, pkgs, dependency }: # override "dependency"
mkDerivation { ... }
```

Also: `makeFlags` must be passed in the `buildPhase`, so I must override the `buildPhase`, am I right? But packages like `dmenu` or `mutt` do not have a `buildPhase` - how to override it then?
