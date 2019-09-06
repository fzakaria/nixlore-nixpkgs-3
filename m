From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 23:44:22 +0000
Message-ID: <57123.c529048248@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-529048248
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A problem with this is that this doesn't give you the full power of overlays. I think with how it's defined right now, it's impossible to do multiple changes to the same attribute in different `packageOverrides`, which standard overlays support.

Sure, but that's just because I made this into a simple demonstration of `functionTo`. I could have made `packageOverrides` into `types.opaque` and concatMapped that list to `overlays` to get exactly the opposite effect, for instance.

(But to be honest, I'm very suspicious of the idea of overriding the same thing differently in different modules and expecting anything good to come out of it. Which is why I use `types.uniq` there.)

> However it might be possible to weave the different layers of the overlays through the merge function, so this can maybe even gotten to work.

Yes, that is the point. In fact, if `overlays` are moved into that module, the problem gets substantially easier.

> But a big problem with this I'm just seeing is that this will be very unnatural and maybe problematic for other package sets. E.g. suppose you want to override some python package in an overlay-style fashion and you decide to use this new way of defining `pythonPackageOverrides` in `config.nix`. What is `self` going to be then? Is it `python.pkgs`/`pythonPackages` or perhaps `python3Packages` because a different overlay changed the default or so?

Even as it is now, in principle, nothing prevents you from doing this:

```
{ pkgs, ... }:
{
  config = {
    python3PackageOverrides = super: {
      whatever = pkgs.python3Packages.whateverElse.overrideAttrs (...);
    };
  };
}
```

But, yes, ideally `pythonPackageOverrides` and such they should take their own set as `super` (not `pkgs` like `perlPackageOverrides` does, for instance), similarly to `overlays`. Then, even without the versioned ones you could do something like this:

```
{ pkgs, ... }:
{
  config = {
    pythonPackageOverrides = super: 
      let pythonPackages = if !super.isPy3k then pkgs.python2Packages else pkgs.python3Packages;
    in {
      whateverElse = super.whateverElse.overrideAttrs (...);
      whatever = pythonPackages.whateverElse;
    };
  };
}
```

But I think we should just have both `pythonPackageOverrides` and the versioned ones (which is exactly why I wanted #40417).
