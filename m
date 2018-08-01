From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Wed, 01 Aug 2018 07:37:14 +0000
Message-ID: <44196.c409480130@nixpkgs.nixlore.dev>
In-Reply-To: <44196@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#issuecomment-409480130
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bear with me for a minute.

- Q: What is `nixpkgs`?
  A: Roughly, a fixed point over an attrset of packages (functions of type `deps -> derivation` applied to `nixpkgs` itself).

- Q: What is `pkg.override`?
  A: A way to override `deps` with an attrset. I would call it `overrideArgs`, but whatever.

- Q: What are `pkg.overrideAttrs` and `pkg.overrideDerivation`?
  A: Ways to override `derivation` in the above. I have no idea why we need both, I think `overrideAttrs` covers all the cases.

- Q: What is `config.packageOverrides`?
  A: A way to override `nixpkgs` by changing the base of the fixed point by merging `nixpkgs` with another attrset.

- Q: What are `overlays`?
  A: A Way to override `nixpkgs` by introducing arbitrary number of additional steps into the fixed point.

- Q: What `overrideWithScope` of this PR adds?
  A: A way to override `deps` with an attrset, duplicating `callPackage` filtering.

- Q: Why?
  A: https://github.com/NixOS/nixpkgs/pull/43828#pullrequestreview-138894720

I'm :+1: on adding this.

Btw, `override*` functions have two dimensions now: they override either deps or the derivation, and either apply raw attrs or filter them out.

- `override`: deps, raw
- `overrideWithScope`: deps, filter
- `overrideDerivation`: should not exist
- `overrideAttrs`: derivation, raw

I have no idea if `overrideAttrs` that filters has any use, though.

Btw btw, if we treat `nixpkgs` as a fixed point over `pkgs -> pkgs` applied to `all-packages.nix` (think `metanixpkgs` with `nixpkgs` as a single package called `nixpkgs` that is made by `callPackage` over itself) with `overlays` introducing arbitrary steps into the fixed point there, then `overlays` are just repeated `override`s of `metanixpkgs` without filtering. Which bears two questions:

- Wouldn't it be nice to expose the whole `nixpkgs` as a package that can be `override`n?
  For instance, this way use-flags will be just such `override`s.

- What is the equivalent of `overlays` for packages?
