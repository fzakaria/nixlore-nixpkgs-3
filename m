From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Target suffix added to source file names when cross-compiling breaks unzip setupHook
Date: Fri, 22 Dec 2017 21:00:27 +0000
Message-ID: <32986.c353673872@nixpkgs.nixlore.dev>
In-Reply-To: <32986@nixpkgs.nixlore.dev>
References: <32986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32986#issuecomment-353673872
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 and I discussed this via IRC,
```
<Sonarpulse> bgamari: ah
<Sonarpulse> ok
<Sonarpulse> bgamari: easiest fix is in splice.nix, the fetchers are already special-cased
<Sonarpulse> so do a buildPackages.buildPackages
<bgamari> this seems like a long road
<Sonarpulse> bgamari: btw somebody should get you nixpkgs access :)
<Sonarpulse> bgamari: this bug, or cross in general?
<bgamari> special-casing fetchers
<Sonarpulse> well i do want to get rid of that eventually, but it will solve your problem, right?
<Sonarpulse> the cross adaptor could also not special-case fix output derivations
* bgamari is trying to find the special-casing
<bgamari> I see we remove them in splice.nix
<bgamari> it would be nice if there were something like a GHC Note documenting how this whole cross story fits together
<bgamari> special cases like this are quite tricky to locatge
<Sonarpulse> bgamari: we need that for now
<Sonarpulse> i think?
<Sonarpulse> wait...
<Sonarpulse> oh!
<Sonarpulse> no...
<Sonarpulse> bgamari: I'm curious where your bad fetcher came from now
<Sonarpulse> because the existing splicign should prevent such things
<Sonarpulse> it's not just a matter of names
* bgamari is confused
<Sonarpulse> it's important the curl or whatever be a native package
<bgamari> I added an echo $curSrc in the zip setuphook
<Sonarpulse> now I suppose fixed output derivations should only have nativeBuildInputs
<bgamari> and it showed a path that has a suffix
<Sonarpulse> in which case host platform doesn't matter
<bgamari> namely vrna2vhjpn42j9pk0ibcj01hz0nx6h1v-setuptools-36.7.1.zip-armv7l-unknown-linux-gnueabihf
<Sonarpulse> so it's fine to have a build != host fetch thing with non-modified name
<Sonarpulse> but if there is any buildInputs in a fixed output derivation
<Sonarpulse> we should be using the buildPackages version of it
<Sonarpulse> to ensure that buildInputs are also native packages
<bgamari> the thing that is suffixed here is a src
<Sonarpulse> yeah
<Sonarpulse> what I was saying earlier was me getting confused that host != target packages get suffixed
<Sonarpulse> that's not true
<Sonarpulse> only build != host
<Sonarpulse> so choices are 1) what we do today, ensure build != host for all fetch* attributes
<bgamari> you mean build == host?
<Sonarpulse> yeah
<Sonarpulse> oops
<Sonarpulse> 2) ensure per-fixed output derivation that host doesn't matter, so that build != host is fine, and don't need to hack in buildPackages
<Sonarpulse> also as to GHC note, i forget what that is
<Sonarpulse> is it something more than just documentation?
<Sonarpulse> the cross-elegant PR does beef of the manual
<Sonarpulse> but i wanted to add a final section of the cross chapter that just like steps through everything
<bgamari> Sonarpulse, well, it's extended form documentation
<Sonarpulse> ok
<bgamari> but is less user documentation and is more implementation centric
<Sonarpulse> gotcha
<Sonarpulse> yeah we do need to split nixpkgs manual into user vs implementation
<bgamari> so it's not clear to me which of these approaches makes more sense
<bgamari> my original idea was to simply accept the fact that the derivation name is not a proper file name
<bgamari> and simply record the original filename
<bgamari> which the setup hook can then look at
<bgamari> e.g. fetchurl would attach an fileName attribute to the derivation
<bgamari> that it produces
<bgamari> which unpackers could then look at
<Sonarpulse> bgamari: that does seem like a good thing regardless :)
<Sonarpulse> but getting rid of suffixes might also be important for caching purposes
<Sonarpulse> can't trust nix implementation to be sane! :/
<bgamari> mm
<bgamari> that is fair
<bgamari> I'm going to try to push the fetchurl change through
<bgamari> since it is something that I know how to do ;)
<gchristensen> Sonarpulse: what do you mean?
<Sonarpulse> bgamari: ok!
<Sonarpulse> gchristensen: with what?
<Sonarpulse> the "sane" comment?
<gchristensen> not trusting nix
<Sonarpulse> oh just lots of low hanging fruit
<Sonarpulse> in terms of perf
<Sonarpulse> correctness it is fine
<gchristensen> ahh
<Sonarpulse> but like the in-memory hashing thing bgamari brought up yesterday
<gchristensen> maybe you're just the people for the job!
<gchristensen> :)
<Sonarpulse> hehe one project at a time, gchristensen!
<gchristensen> same feeling :P
<bgamari> Sonarpulse, hmm, actually, if I did attach such an attribute to the source derivation, how would I access it from the setup hook?
<Sonarpulse> bgamari: uhhhh not sure
* bgamari is still quite hazy on exactly what variables are in scope in builders and hooks
<Sonarpulse> the only way to get information from a dependency in bash
<Sonarpulse> is to read it from a file
<Sonarpulse> stdenv's setup script ultimately gets the info from that
<bgamari> unfortunately the only file we have is $src
<Sonarpulse> there is ways to do it in nix, of course, but that is quite a change from the setup hooks
<bgamari> which isn't the derivation
<Sonarpulse> bgamari: yeah i think making the cross adapter special case fixed output derivations will be easier :/
<bgamari> hmm, alright, perhaps this won't work afterall
<bgamari> yes, it seems like it
<Sonarpulse> bgamari: pkgs/build-support/fetch*
<Sonarpulse> if you look at those, you can figure out what makes a derivation fixed output
<Sonarpulse> I don't know off hand, actually
<Sonarpulse> but there are some outputHashMode things
<Sonarpulse> nix manual might say
<Sonarpulse> (to be clear, i think it's very easy to do something that will mostly work, just a little bit more reading to do something that works in all cases)
<Sonarpulse> then pkgs/stdenv/adapters.nix is the actual cross stdenv adapter
<Sonarpulse> and pkgs/top-level/splice.nix has the soon-to-be-unneeded splicing
<Sonarpulse> all you got to do in the adapter is a) don't change the name b) make sure there are no (propagated)buildInputs, just native
<bgamari> right
<Sonarpulse> I'd chip in myself, but got some other work I should be doing
<bgamari> Sonarpulse, is the name changing logic not in adapters.nix?
<Sonarpulse> bgamari: oh, maybe it moved it to pkgs/stdenv/make-derivation.nix
* Sonarpulse wants to get rid of the cross adapter
<Sonarpulse> there's no reason pkgs/stdenv/make-derivation.nix and pkgs/stdenv/cross/default.nix aren't sufficient for everything we need
<gchristensen> anyone here know the impact of nss and nspr updates? I'd like to merge this ASAP. any reason to wait? https://github.com/NixOS/nixpkgs/pull/32956 cc fpletz, domenkozar, niksnut, Sonarpulse, clever
<gchristensen> ^ on 17.09
<bgamari> Sonarpulse, right
<Sonarpulse> bgamari: we're actually quite close to getting rid of it too
<Sonarpulse> I can get rid of the propgated stuff with your binutils patch
<Sonarpulse> and move in the extra file and gnu-config update deps
```
The conclusion is that we will simply avoid adding a host suffix for fixed-output derivations without host runtime dependencies (e.g. like source tarballs).
