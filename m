From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Sat, 28 Apr 2018 09:15:04 +0000
Message-ID: <39515.c385156408@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-385156408
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I think this is a good example of premature optimization. Unless your project will break with a larger version of imagemagick, it should just refer to imagemagick.override { enablePNG = true; }

If I were to not care about the closure size, why would I be thinking about using overrides at all? First I would just write `imagemagick` (just like it's done in ~200 places in Nixpkgs already) and see if it includes the necessary stuff I need or not. If it does work and the closure size of that is already not too bad for my purposes I won't be concerning my mind of whether `imagemagick` even supports disabling various formats in the first place.

> The problem is going to come up when there's another package in your Docker container that needs to have a bigger imagemagick. Nix doesn't know that your package could have used the larger version of imagemagick so you'll wind up with BOTH imagemagick-light and imagemagick-full. 

But that problem becomes even more likely to happen when overrides are used instead of using things like `imagemagickBig`. E.g. if Nixpkgs has a package `foo` which needs say, imagemagick with ghostscript support and `bar` which needs imagemagick with ffmpeg support, and I have a personal project `baz` which needs both `foo` and `bar`, I would be better off if `foo` and `bar` both just depended on `imagemagickBig` instead each of them depending on `imagemagick.override { ghostscriptSupport = true; }` and `imagemagick.override { ffmpegSupport = true; }`.

> My main objection is putting "light" in the attribute name. [..] A key insight to all of this is each top-level attribute in all-packages.nix should have a unique "src" attribute.

Why so? Even without this `-light` business and the ones you mentioned there are several other counterexamples. What about `linux_hardened` (not the copperhead variant)? What about `ubootBeagleboneBlack` and `ubootRaspberryPi` and other U-Boot builds made from the same upstream source? What about `libopcodes` and `libbfd` (IIRC)?

Also as mentioned, in the current state of Nixpkgs, the existence of things like `imagemagickBig` are discoverable with either `nix-env` or the Packages page on the website, while all those `enableFoo` flags are not except by reading the source. With things like `emacs25-nox` the user has a guarantee that they can get the package from the binary cache and don't need to compile the package from source, with `.override` there is no such guarantee. Until these issues are solved first, deprecating this `-light` business is a reduction in functionality and should not be done, IMO.
