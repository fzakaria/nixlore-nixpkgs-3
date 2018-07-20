From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 20 Jul 2018 14:14:23 +0000
Message-ID: <43795.c406613347@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406613347
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have given a first run at building all executables on Stackage, statically.

https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix#L257-L259

See [this post](https://github.com/nh2/static-haskell-nix/issues/4#issuecomment-406612724) for full build outputs.

It took around 3 hours to get there (I built with 5 machines).

The final status line, `[2/961/963 built (49 failed), 4245 copied (19215.1 MiB), 210.7 MiB DL]` already gives us some information on the success.

The program didn't terminate; right now it's

* stuck on `building darcs-2.14.1`
* `dist/build/test-courier/test-courier` from the `courier` package is stuck on a 100% CPU loop for the last 11 hours

Insights:

* 6 of the 49 failed executables failed because of https://github.com/NixOS/nixpkgs/issues/43849
  * this can be fixed by either putting `Cabal = Cabal_patched;` into the `haskellPackagesWithLibsReadyForStaticLinking` `overrides` (I would like to avoid it that unpatched Cabal can be used for most packages)
  * or putting `useFixedCabal` on all the dependencies used in `Setup.hs` of those 6 packages (as described in the linked ticket, it can be very cumbersome to figure out which are those dependencies)
* 15 failed because of `cannot find -l*`, so static libs are missing for those libraries. These are:
  * The libraries in question are:
    * `bz2`
    * `crypto`
    * `curl`
    * `expat`
    * `girepository-1.0`
    * `glib-2.0`
    * `gobject-2.0`
    * `mpfr`
    * `nettle`
    * `pcre`
    * `pq`
    * `ssl`
    * `xml2`
  * That's not a lot, fixes for this should be done in [this section](https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix#L171-L176) similar to the other libs we already have overridden there.
