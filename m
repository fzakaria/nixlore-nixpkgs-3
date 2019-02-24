From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 08:11:05 +0000
Message-ID: <56227.c466744720@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466744720
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer

> 1. Any non-trivial USE flags are going to cause mass rebuilds.

Any non-trivial use of overlays is also causing a mass rebuild.

> It also leads to fragmentation, where we now need to know what USE flags you have set when you report that something is broken.

Sure, so do overlays. The `~/.config/nixpkgs/config.nix` and similar influence nixpkgs evaluation in meaningful ways without USE flags anyway, which is why I insert the contents of $NIXPKGS_CONFIG into every single PR I make.

> Unlike Gentoo, very few users expect to have to rebuild everything from source.

> We have a hard enough time getting things to work correctly in vanilla Nixpkgs without having to worry about every permutation of Nixpkgs a user might have (this of course applies to overlays too, but i think there is less of an expectation that an overlay will work).

1. I don't see a problem if this is clearly documented. And it is documented in the source. Moreover, I can even suggest _not_ documenting USE flags in the nixpkgs manual so that the average user wouldn't even know any of this exist.

2. In practice, options _are_ usually orthogonal, which means most permutations, when applied via `extraScope` (see below), _will_ actually work. I have been using the previous iteration of this to apply a bunch of overrides to `extraScope` in my config for years (like 5 or so):

```nix
config.common = {
  gpgSupport = true;
  x11Support = graphical;
  sdlSupport = graphical;
  graphicsSupport = graphical;
  xineramaSupport = graphical;
  xvSupport = graphical;
  screenSaverSupport = graphical;
  jackaudioSupport = true;
  ... and many more ...
};
...
```

(`graphical` is a custom NixOS option that influences a bunch of stuff). I have never had any problems with this.

If this orthogonality was not present then sequential overrides already common in nixpkgs and hence overlays also wouldn't make any sense and would be constantly broken. But they are not.

More importantly, note that the big advantage of this `extraScope` technique over overrides and hence overlays is that `extraScope` comes before attribute defaults in package expression (as applied by `callPackage`), which means that if you have

```nix
{ stdenv
, someOption ? value
, otherOption ? someOption }: ...
```

then overriding `someOption` via `extraScope` will also override `otherOption`, while overriding via `.override` will not because `makeOverridable` will already have fixed the old value inside.

This makes a huge difference as you don't even need to look at the package expression to get the correct result, package expression will manage it for you automagically (and if it doesn't you just fix one broken expression, not all your overrides).

(Yep, I should have documented this in the commit messages. Sorry, after 5 years all this is common sense to me, I forgot, will do later.)

> For this same reason, I think we should start discouraging config flags like ```config.pulseaudio``` or ```config.cudaSupport``` as they are almost guaranteed to be broken without having a whole new jobset on Hydra.

> 2. You can accomplish the exact same thing as USE flags with your own overlay.

> As long as you know which packages you are using, you just have to do an override for each package with the flag.

Except with overlays for `cudaSupport` or `pulseaudio` I will have to carefully read the source of all the derivations I use to see if any options depend on each other, then carefully override all of them, then follow changes to nixpkgs to monitor changes to dependencies between said opinions and fix my overrides on updates, and tolerate the 2x memory consumption introduced by `.override`for those derivations for the rest of my life.

Similarly, to make a consistent fully headless system with overlays I will have to carefully read and override, follow nikpkgs changes and tolerate 2x memory consumption for about half of all the packages I use. This is pretty much equivalent to maintaining a separate fork of nixpkgs all by myself. Thanks, but no thanks.

Meanwhile, with `extraScope` overriding either takes a single line of config, everything else is automagical.

> I just think the same thing could be accomplished with overlays, with much more specificity,

Sure, with inhuman amounts of work and 2x more memory.

> and less mass rebuilds.

[Citation needed] Overriding most core packages will cause a mass rebuild anyway, AFAICS.
