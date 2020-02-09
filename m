From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 13:25:59 +0000
Message-ID: <79115.c583845154@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583845154
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> firefox*: use version instead of ffversion
> Can we not do that, please? This will make this derivation into "no way back for tor-browser and icecat, ever", unless that commit is reverted. 

That would be a fair way forward, wouldn't it? It doesn't leave artifacts behind that are from an era where we did support multiple flavors. Anyone that wants to add more flavors can just also carry that revert (or some version of it) in the respective PR. In general we shouldn't optimize for eventualities but on what makes things better going forward. In this specific case, having heard an opinion on the topic and a PR that adds a flavor, we should probably just not carry that specific change.


> Some of the cleanup this does I like, but the rest, and the resulting state, IMHO, are completely insane.

However `insane` might be defined it feels disrespectful to me. Keep in mind we have many different language and cultural backgrounds in the community. Just thinking that the English definition is enough sounds misleading to me.


>Which is why, if this gets merged, then the first public branch of SLNOS will be an indefinitely maintained revert of this + #77507 (which will be impossible with this applied, so it will have to be closed).

That would be a fine reaction. I don't think we as Nixpkgs should optimize for whatever a fork might decide to do. We should probably not throw stones tho... Thus my argument on the `ffversion` change.

If you want to carry the older Firefox expression in SLNOS you are more then welcome to do so. We aren't stopping you. Hearing about SLNOS always sounds like you are trying to threaten us with forking things off. Maybe that is the best way forward?


@7c6f434c 

> So, basically for FF ESR 52 there is no reasoned motivation given why not «mark insecure and set hydraPlatforms to empty»; probably moving the expression to 52.nix and cleaning the default.nix.

If there are enough users to justify that, yes. I've heard from a few users of that, it is probably reasonable to do. I'll let @flokli decide if he wants to adjust this PR to that. I would approve/merge this PR with the `ffversion` change reverted.

How about we let those people that need those versions, and that seem to be capable of doing so, create a PR for that file then? IMHO the `common.nix` should apply to the latest ESR and stable version of Firefox and potentially to a (real) `tor-browser` (not just alike) build that is based on the currently supported ESR release of Firefox. If icecat catches up we will have to see about that. I would guess they'd fall behind quickly enough to also warrant a dedicated file.

For the time being it is probably fair to just not carry them anymore. They are out of support, insecure and you should not advertise it as a way forward to "new" users. You can pull them from an old nixpkgs revision etc.. It is not like we make it impossible to use the old (insecure) versions. In the long term those interested in maintaining them should take care of maintaining them as dedicated expressions.

As a side note: What kind of plugins are you still using on the old browser? What is your long-term plan to no longer depend on abandoned software? How do you ensure you aren't exposing it to the internet?


>Removing ffVersion looks hostile to overlays without noticeable benefit. Nixpkgs was never good at overridability, but this is just making it worse.

Granted, as commented in the initial suggestion I was looking for opinions. Neither of you responded back then but now we have a clearer picture on that topic. Thank you :-)


>Could we please have an RFC on the topic of removal packages with unreplaced use-case and removal of customisability? I want to be able to predict what to expect over time given that I have some packages installed with zero upstream activity (but written well enough to be better software than a typical release of «maintained» things)…

I don't think that is really helping here. I think removal of old packages is perfectly warranted given that you can always use an older version from an older nixpkgs. Since you do not care about the security implications that shouldn't be an issue for your.

Being able to cut off some craft from multiple years of updating is great. We have git to go back in time and fetch that old derivation, if ever needed. I would like to motivate anyone that uses old software that would generally not be part of a distribution anymore yet has to be linked against recent system libs to open a PR for that to make a case. I think Nixpkgs should over time evolve and carry current version of (all the stable channels). A browser vendor breaking the plugin API is probably not enough of a reason to keep supporting that browser forever. It has been years already.
