From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 08 Feb 2020 20:26:06 +0000
Message-ID: <77507.c583773523@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-583773523
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc

> * probably not disable the tor launcher? I'm not the expert here, but that feels shady to me

1) Can you explain your reasoning? Tor launcher is just a thing that launches tor daemon when you launch tor-browser, I don't see how disabling it can be "shady", it is even a official configure flag (albeit currently a broken one).

2) Your are free to try to built it with that option enabled. Neither me nor the original SLNOS maintainer were able to, after lots and lots of effort. Also note that it would also make tor-browser derivation try to run its own tor daemon, which is counterproductive even if we could, since we have a superior NixOS tor module that is at the very least user-isolated from the browser (and also declaratively configured and all that NixOS stuff). Ideally, we should patch tor-launcher so that it would control NixOS's tor daemon (which we could, in principle), but that's another patch we don't have and, unless someone good with tor-browser sources steps in, would not have in a foreseeable future. Also, after this discussion I feel it would just become another patch of contention ("More fingerprinting opportunities!") even if we would mysteriously get it somehow.

> * build from upstream's sources
> * not include old or out of date versions
> * if patches are needed, include them with `fetchpatch`, not by pointing to an alternative source -- ideally with a reference to an upstream ticket

Alright, sure, that is actionable, I can do that. The first item would be very inconvenient for many users since upstream sources are blocked in many countries, but if you want that, I can do it, sure.

So, can you make a binding promise that you would merge this if I

- remove old versions,
- change the source to `fetchgit` from upstream and apply SLNOS patches with `fetchpatch` instead, and
- rename this into "not-tor-browser" (or whatever else of your choice, not on your list, but a recurring complaint above; which does not make sense to me, see "read the previous statement" below, again, but whatever)

?

If yes, then please explicitly say "I promise to merge this if those complaints are addressed" and reopen this, because as it is, I feel like I'm just being bullied by being asked do the impossible here, which is not very motivating for spending effort on this PR.

@flokli

>  - why versions based on unsupported packages have been re-introduced regardless

As I said above, because removing them is easy. For firefox derivations I prefer to keep at least one version back, because, unfortunately, things frequently break there: usually plugins stop working properly (yes, even after firefox 52, unfortunately, new plugin system also breaks) and you have to either disable them until they update, or wait on the previous version, which, IMHO, should be a user choice.

>  - why the way some things are handled should offer less fingerprinting surface

As I said above, compared to Firefox, not vanilla TBB. Why? Simply because it is tor-browser source + four patches that make it work with Nix properly. Just take a look at the tor-browser patches on top of Firefox (https://git.torproject.org/tor-browser.git) yourself.

> I don't even think building tor-browser from source ourselves is a good idea in first place.
> ... because ... fingerprinting ... (again)

Again, those who want the arguably more vanilla experience are free to use the official binary package `patchelf`ed for Nix. Which, by the way, also introduces its own fingerprinting opportunities, since our `tor-browser-bundle-bin` derivation (`pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix`) is far from being a trivial wrapper, since, of course, we _CAN'T HAVE THE ORIGINAL TOR BROWSER BUNDLING_ with Nix.

`tor-browser-bundle-bin` does lots wrapping so that the bundle could live outside of /nix/store, SLNOS patchset simply reverts the bundle patches that introduce the problem in the first place (and, in the latest version, also disables tor-launcher properly, since the upstream is broken). That's _the only thing SLNOS patchset does_.

READ THE PREVIOUS STATEMENT, TWICE, PLEASE! Seriously, I'm tired reiterating this and people ignoring this point and implying SLNOS patches do something mysterious or shady. Stop spreading FUD (Fear Uncertainty Doubt) and just took at the source already, please! Which is why I'm against renaming it, but whatever, please.

(Also, I'm sure Izuna from the English translation of "No Game No Life" will approve of the previous paragraph. That absolutely was not intentional.)

Anyway. If you want the same fingerprinting the official thing has you will have to use Tails.

>  - the misleading tor-browser name

Like I said above, it is not. But whatever, sure, I can change it, suggestions other that "not-tor-browser" are welcome.

> This behaviour is a very exhausting communication culture,

I agree wholeheartedly. But I like then people write me fan mail about conversations like this a couple years later noting I was completely right in retrospect. Thus, I try to view any change through a prism of "will it be a good thing 5 years later or not", and #79115 is clearly not, which is why I will complain until most of that change is reverted, if it is ever merged, and will maintain a revert of it regardless of anyone's wishes.

Meanwhile, I think that making of non-actionable requirements should be made a Code Of Conduct violations or whatever.

> and I'm also not really a fan of the violent language used in some places (like naming cleanup efforts as "insane",

Ha-ha. https://www.dictionary.com/browse/insane in that context clearly defines it as

>> insane =def utterly senseless

Which sure is very "violent".

Also, I explicitly said I liked the cleanup part, but I do find the rest of that PR to be utterly senseless because you are either applying changes that will need to be immediately reverted in case either of icecat or tor-browser are to be reintroduced to Nixpkgs.

Also, I think that breaking other people's toys (that is, removing derivations you clearly don't even use yourself) is much more "violent".

> and simply ignoring questions.)

Please point explicitly to anything I ignored, I don't think I ignored anything, neither in this message, nor in my messages above.

> As continuously explained in multiple places, including #79115, maintainability of the firefox expression is important to nixpkgs maintainers.

Sure.

> We'd like to be able to address firefox security updates promptly.

Sure. Since those don't require any changes to the build process, I don't really see how removal of anything from `common.nix`, nor how the removal of mostly unrelated derivations from `packages.nix` helps.

> This includes being able to test things,

Sure. But by removing derivations you will be able to test _less_, not more. This makes absolutely no sense to me.

> and maintaining high quality

This does not mean anything unless you define "high quality" via RFC or something. I think a derivation supporting more build options is higher quality than the reverse.

> and dropping unsupported stuff (which is what #79115 does).

Which also does not make any sense. You don't even need to build that stuff. If you look at git-log you'll notice that those older derivations are getting broken from time to time and people that care about them fix them. Which is completely fine, IMHO. And adds near-zero maintenance cost to those editing the main firefox expression otherwise.

But if you goal is to improve maintainability, and people really do complain about the current state of `common.nix` somewhere (for which, I remind you, you did not corroborate any links to evidence), all you needed to do is to _copy_ `common.nix` and simplify it so that it only works for the latest version of firefox or whatever. Which, let's be honest, would not simplify a lot (hence my "utterly senseless" appraisal of such changes). But it easy to do, and it would not break anything for anyone else.

> Adding things that are hard/impossible to test and maintain, not documented and hardly understandable, with contributors hard to reach are a huge maintenance burden and risk.

Like I noted above, I disagree, since the stated method does not actually bring you closer to any of your stated goals, but if you want a marginally simpler `common.nix` -- just copy the expression and never touch the old one again. Problem solved.

> I'm also a fan of a privacy-first and software-freedom friendly browser, and I'm pretty certain we can add something like this to nixpkgs, if it comes up with a manageable patchset, but I don't think the approach suggested in this PR is the right way forward.

Did you actually read the source of SLNOS/tor-browser? I think, you did not. Did you ever run it? I doubt it. Because it exactly what you describe you want and you just removed it.
