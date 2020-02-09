From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 15:03:34 +0000
Message-ID: <79115.c583855058@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583855058
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir

> the derivation

To be more specific, I'd say that the way forward that would make most sense (ugh, convoluted!, but now I wonder what positive adjectives I'm allowed to use to not seem "disruptive", since any positive adjective used here will logically imply that its negation applies to this PR, which is "violent", apparently...) would be to

- first apply the noop cleanup part of this to `common.nix` (the syntax and layout changes), which I think we all agree is fine, then
- copy the file and make the latest firefox and the latest ESR refer to it, then
- apply all the simplification to the new file, leaving the old one alone (or vice versa, by making an `old.nix` or whatever and making all the old expressions use it),
- then we should vote on expressions we will want to remove, if any.

After first three steps the removal part becomes completely non-obvious because let's assume for a second that tor-browser gets merged back and icecat gets updated. What goes where then? Do tor-browser and icecat use the same expression as firefox and ESR or not? If yes, then this PR makes absolutely no sense, since most of it would be reverted. If no, then we would have two almost identical files one of which (the firefox one) is marginally simpler.

> However `insane` might be defined it feels disrespectful to me.

No disrespect was intended, but whatever, sure, note taken.

> You can pull them from an old nixpkgs revision etc..

As explained in https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-582411034 (shared libraries part), sometimes you can not, to quote:

>> Firstly, it's not only disk, but also RAM, because all those shared libraries are _shared_, which is the whole point.
>>
>> Secondly, it depends on your requirements. If you force this design decision you'll just force out anyone who can't have that much disk and RAM. E.g. most single-board ARM devices.
>>
>> So, I'd say this is a tradeoff that needs to be discussed in general. I'm not aware of the official policy here. Before this fashionable zeal of removing useful stuff from Nixpkgs started I felt like a the general policy was the reverse one: merging derivations that could be merged. /cc @Ericson2314 on this point.
>>
>> That is to say, I think changing this policy needs an RFC.

Next.

> Hearing about SLNOS always sounds like you are trying to threaten us with forking things off.

"Violent", "threaten". Ha-ha. "Threaten" implies some zero-sum game, which would be what here? You won't have users for derivations you remove.

Do I mention SLNOS to make you think "hmm, do we really want this removed? we claim the problem is with maintainership, but here's a guy that says he will maintain it anyway, why don't we just leave it as is?". Absolutely.

> Maybe that is the best way forward?

Well, no. IMHO, ideally, we would just apply noop cleanup to `common.nix`, merge #77507, then maybe remove esr-60 and icecat-52 (the latter of which is a less obvious decision, since it is as useful as firefox-52, but completely free, which some users might want anyway) and be done with this. But I have a feeling that won't be the case. My plan, if this or a version of this I don't like gets merged, is to do what I outlined above in SLNOS regardless. In the worst case, there would be two versions of `common.nix`, which is not ideal, but whatever.

> to a (real) `tor-browser` (not just alike) build that is based on the currently supported ESR release of Firefox

Ugh, FUD again. SLNOS/tor-browser (#77507) is not "alike" it is a straightforward adaptation of tor-browser to Nix. See around "tor-browser-bundle-bin" in https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-583773523, to quote the relevant part:

>> Again, those who want the arguably more vanilla experience are free to use the official binary package `patchelf`ed for Nix. Which, by the way, also introduces its own fingerprinting opportunities, since our `tor-browser-bundle-bin` derivation (`pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix`) is far from being a trivial wrapper, since, of course, we _CAN'T HAVE THE ORIGINAL TOR BROWSER BUNDLING_ with Nix.
>>
>> `tor-browser-bundle-bin` does lots wrapping so that the bundle could live outside of /nix/store, SLNOS patchset simply reverts the bundle patches that introduce the problem in the first place (and, in the latest version, also disables tor-launcher properly, since the upstream is broken). That's _the only thing SLNOS patchset does_.
>>
>> READ THE PREVIOUS STATEMENT, TWICE, PLEASE! Seriously, I'm tired reiterating this and people ignoring this point and implying SLNOS patches do something mysterious or shady. Stop spreading FUD (Fear Uncertainty Doubt) and just took at the source already, please! Which is why I'm against renaming it, but whatever, please.

Next.

> For the time being it is probably fair to just not carry them anymore. They are out of support, insecure and you should not advertise it as a way forward to "new" users.

We reiterated this ten times already. Clearly the two sides disagree on this point. Let's discuss something actionable. What if we make `check-meta.nix` emit warnings when packages with `knownVulnerabilities` are evaluated, regardless of any `config.permitted*` things? Will that suffice to be considered "not advertisement"?

> As a side note: What kind of plugins are you still using on the old browser?

Not a question to me, but I use firefox-52 to run an hOCR addon (to edit the outputs produces by `tesseract`).

> What is your long-term plan to no longer depend on abandoned software?

It works, why should I care?

> How do you ensure you aren't exposing it to the internet?

"Work offline" toggle in Firefox, duh.

> Being able to cut off some craft from multiple years of updating is great. We have git to go back in time and fetch that old derivation, if ever needed.

That would be a great idea if newer versions subsumed the older ones in function. But this is clearly not the case here.

I agree that Nixpkgs should not be a "museum of historically important versions you can build even today", but when upstream drops something people still use I think as a distribution we have to maintain all relevant versions.
