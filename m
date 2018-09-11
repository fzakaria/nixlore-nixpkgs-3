From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 11 Sep 2018 20:09:53 +0000
Message-ID: <38698.c420408389@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420408389
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think the immediate thing we should do is merge this to `staging` ASAP, in order to go ahead and get this in the pipeline to hit `master`. What I will probably do is rebase things again in order to get them in a clean state on top of `staging`, since it's still active right now, and it will trickle in through `staging-next`. I think most of the downstream consumers (the 1,200 packages) are mostly just due to PostgreSQL 10 becoming the default, requiring all `libpq` clients to be rebuilt.

Doing this I think will mostly just require fixing up the remaining tests and hitting The Big Button. (Unfortunately there was also a regression in the PostgreSQL 11 JIT support, meaning the closure size is bloated again, but I think I can fix it easily, and the user has to opt into 11beta2/11beta3 anyway...)

The NixOS 18.09 question is trickier. I have asked @samueldr about an exception on IRC, and I would also like @vcunat's opinion, so I await their judgement. @basvandijk, it looks like you're already doing this in your LumiGuide fork[1] -- so if we get an exception, I think we can use that as the basis for a cherry pick into `staging-18.09` nicely as well, which will hopefully get brought in one final time before the release.

In the event this is barred, I'd suggest we can keep maintaining an independent fork that we merge with `release-18.09` regularly, for people who want it, although it would be unfortunate (but understandable).

Realistically, my biggest concern about merging this to 18.09 is if the API needs to change again in any substantial way for 19.03, due to feedback from users. That would cause some annoying churn between two releases. **But**, I think even if I had merged this a month ago, we'd still be in the same place -- the vast majority of users would not be updating or testing this new API until after the release _anyway_. Meaning the end result would have been the same: we probably would only have reliable feedback well after "The point of no return". I think that's probably just part of the game...

Alternatively, if this hit 18.09 --  we could take any feedback from this new API and roll it into 19.09, in order to ensure we have adequate time for cleanup of prior code, and any future amendments, leaving the gap of 19.03 for one release. This would also be livable, in my opinion. I think that, given an exception, this would probably be the right thing to do, provided we had to rework anything substantially.

@vcunat, @samueldr -- please let us know what you think, and @basvandijk and I can certainly handle it.

---

[1] Just curious, are you already using this work at LumiGuide? I've been using it successfully for several months on my server, so I'm curious.
