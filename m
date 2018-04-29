From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Sun, 29 Apr 2018 06:29:18 +0000
Message-ID: <39515.c385229274@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-385229274
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that problem becomes even more likely to happen when overrides are used instead of using things like imagemagickBig. E.g. if Nixpkgs has a package foo which needs say, imagemagick with ghostscript support and bar which needs imagemagick with ffmpeg support, and I have a personal project baz which needs both foo and bar, I would be better off if foo and bar both just depended on imagemagickBig instead each of them depending on imagemagick.override { ghostscriptSupport = true; } and imagemagick.override { ffmpegSupport = true; }.

It's more likely at least when the default imagemagick doesn't have ffmpegSupport or ghostscriptSupport. But with package overrides we can change the default to optimize our closure:

```
{
  packageOverrides = pkgs: rec {
    imagemagick = pkgs.defaultOverrides.imagemagickBig;
  };
}
```

Our new imagemagick will be identical to ```imagemagick.override { ghostscriptSupport = true; }``` and ```imagemagick.override { ffmpegSupport = true; }```. AFAICT this only works correctly when packages are being honest about what they really need from imagemagick and not trying to optimize with underspecified concepts like ```imagemagickMinimal``` and ```imagemagickFull```.

> Why so? Even without this -light business and the ones you mentioned there are several other counterexamples. What about linux_hardened (not the copperhead variant)? What about ubootBeagleboneBlack and ubootRaspberryPi and other U-Boot builds made from the same upstream source? What about libopcodes and libbfd (IIRC)?

So-

- Because linux_hardened is derived from "Linux", it should not be used as a dependency directly. IMO putting multiple Linux derivatives in all-packages.nix invites users to depend on it in their packages and should probably be somewhere else.
- Hopefully some day we can handle the uboot stuff entirely within cross compilation but it probably is not possible right now. Since no package depends on them directly they're probably fine to leave in for legacy purposes (although in principle they should be in their own attribute sets).
- libopcodes and libbfd might have a legit reason for reusing binutils source. I'm not sure why they are packaged like that. From what I understand though, binutils already builds both of them so it should be possible to put them into a separate output under binutils (in theory at least- bootstrapping can get awfully complicated).

> Also as mentioned, in the current state of Nixpkgs, the existence of things like imagemagickBig are discoverable with either nix-env or the Packages page on the website, while all those enableFoo flags are not except by reading the source. With things like emacs25-nox the user has a guarantee that they can get the package from the binary cache and don't need to compile the package from source, with .override there is no such guarantee. Until these issues are solved first, deprecating this -light business is a reduction in functionality and should not be done, IMO.

Yes, discoverability is definitely an issue with flags. I wouldn't necessarily say that the status quo is very discoverable either though (for the longest time, I thought emacs25-nox was somehow related to @madjar's nox). One thing that's important to realize though is that we can use things from the binary cache without referring to them directly. Nix's hashing means that it can't tell the difference between:

```
foo = callPackage ./foo {
  emacs = emac25-nox;
};
```

and

```
foo = callPackage ./foo {
  emacs = emacs25.override { withX = false; };
};
```

and substitution will occur in both.

Part of what is missing from all of this is a good way for Hydra to put overlays into the binary cache. I am looking into doing something like this in #39580 & I think something like a default "headless" overlay in the binary cache could be really useful. For now, though, this PR keeps our overrides in the binary cache (and we can certainly add more).
