From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 12:07:58 +0000
Message-ID: <40417.c388622106@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-388622106
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The manual explains how a `packageOverrides` (which is indeed NOT the same as one may use for the top-level) can be passed into `python`.

I see, I got confused by the fact that `python` gets called via `callPackage` with `packageOverrides` arg, my bad.

> What did not work?

All I wanted is something like
```nix
nixpkgs.config.pythonPackageOverrides = self: super: {
   youtube-dl = super.youtube-dl-light;
};
```
But it seems I neeed to do
```nix
nixpkgs.config.packageOverrides = pkgs: let
  pyoverrides = self: super: {
    youtube-dl = super.youtube-dl-light;
  };
in {
  <for all python versions X>
  pythonX = pkgs.pythonX.override {inherit packageOverrides;};
};
```
instead.

> This does completely break the current documented and used way of overriding.

I see. Well, before I made this I might have been ok with the original way, but now I think that Haskell/R way is superior.

- It's much simpler for this use case. For instance, nixpkgs refers to `youtube-dl` via several python versions, so you will have to override them all, and this style is much better for this.

- You still can override per-version in this style by matching on `isPy*`.

- You still can override without `config` as before by doing
```nix
pyPackages = pythonPackages.override {
  overrides = self: super: {
    foo = self.callPackage ../src/foo {};
  };
};
```
like with Haskell infra.

TBH, now I feel like removing `pkgs` and moving `buildEnv` and `withPackages` `passthru`s from python derivations to `python-packages.nix` to make Python and Haskell infra match in usage completely in this regard (i.e., e.g. you would need to do `python2Packages.pythonWithPackages arg` instead of `python2.withPackages arg`).

I can fix the doc, commit messages and PR title if you feel like merging such a change. I will make the old way work again, but I intend to deprecate it.

Thoughts?
