From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Fri, 28 Jul 2017 23:08:14 +0000
Message-ID: <25980.c318781881@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-318781881
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyarly

> The division into multiple files was after consultation with @zimbatm, who had (effectively) the converse objection to the previous PR that did simply try to extend the bundlerEnv builder - much of the functionality was much more complicated as a result. Anyway, if there's a discussion about rolling this back to the original form (see #23000), I'd want to include him in that conversation.

Ah. I didn't realize that I was effectively pulling you in two directions.

> Regarding the TAP stuff: I quickly found that the behaviors I was trying to add were more complicated that I could reasonably hand test. My Ruby-land instincts were to do as much TDD as I could manage (which I assume you can identify with), and queries in IRC came up with a kind of general shrug.

Yeah, I totally appreciate that. I think that's an awesome initiative, and I definitely want to see some push-button approach to vetting that the whole thing works as expected.

> That said, I feel like there is value in the stuff I've started here, if only because the existing testing framework targets the integration level.

Definitely! My only concern was that if it wasn't _completely_ functional (and maybe it is -- feel free to correct me), it might add to the cognitive overhead of getting involved in this corner of Nixpkgs. I've been burned many times from jumping into a project where I crawl into some corner, take a look around and then start building up a mental model for the common vernacular, and the what-does-what and what-goes-where, only for someone (all to late!) to exclaim "oh, don't look there, that's _<dead-code / future-but-not-integrated-work / whatever>_!" So this quite possibly was a knee-jerk reaction, and it may not have been warranted (apologies!).

> I appreciate your empathy about all this. This PR is months in the making, and does directly serve needs I have related to doing Ruby development work in Nix - one of the things that first drew me to Nix{,pkgs,OS} in the first.

I know how it can be. Getting the initial bits of the Bundler support in place was incredibly taxing (my [PR](https://github.com/rubygems/rubygems.org/pull/713) to add SHAs to Rubygems.org languished due to them deciding to rewrite the git history right around the same time, and suggestions to Bundler to make things more amenable to packaging fell on deaf ears). I presume you're getting a taste of that here, and I apologize for that. I hope (and I suspect) that things will go little more smoothly in future endeavors. Sadly, interest in Ruby is a little underrepresented in the Nix community (though certainly non-zero), which I think is another chicken-and-egg thing: if the Ruby stuff is painful, why would any Rubyists want to invest in improving any of it? I hope things will improve and that things will no longer be blocked on just me and/or @zimbatm, and as such, your interest - and more importantly, involvement - is very, very much appreciated!

> Maybe the thing to do is an RFC on the mailing list? (sadly you cannot see me flinch as I suggest that)

A confession: I haven't read a single personal email in about 2 months. Sounds crazy, I know, but I figure if it's important, someone will either ring me or meet me in meat-space. I've been really strung out and oversubscribed, and something - for the sake of my sanity - had to give. Email - what with the incessant recruiter spam, shitty product ads, Yelp/Amazon/dozens-of-similar-ilk alerts that consistently evade my filters (they keep changing the domain names and such; none of them obey my request to unsubscribe; and I can't mark them as spam or I'll risk _not_ receiving the shit I _do_ want, like order receipts) - was just the thing I needed a break from. Thus, I'm now a proud "inbox 3K" person, and it feels great. I'll probably have to get back to reality at some point, but for now I'm going to savor it.

In short, I had no idea you emailed the mailing list :stuck_out_tongue_winking_eye:.

----

Alright, so about the fate of this PR. I _really_ want all this stuff in Nixpkgs - the _only_ thing that I have the slightest concern with is the _shape_ of the thing. Function-wise, it's solid :+1:.

So here's where I feel bad -- I actually really like the idea of extending the underlying `bundlerEnv` directly, rather than adding a separate thing. From looking at the [last comment on #23000](https://github.com/NixOS/nixpkgs/pull/23000#issuecomment-292819289), it looks like you discussed this with @zimbatm somewhere else (perhaps IRC); maybe if I knew what sort of [pros and cons](https://www.reddit.com/r/SiliconValleyHBO/comments/36btml/the_swot_board_about_blaine/) were sorted out, I might change my stance. Right now, I _think_ we can keep the convenience of one go-to solution for Nix-ifying a Bundler setup, without adding too much complexity to what's already there. But I also appreciate your position of being pulled between two reviewers.

**So here's my thinking (i.e. TL;DR):** instead of pulling you in two directions, lets accept this **now**. The onus will then be on me to submit any subsequent PRs for your and @zimbatm's review (and any other interested parties, should they exist). We have about a month until the 17.09 branch-off, so I'll implement and propose any breaking changes within that window. That should get your changes in and avoid bit-rot, and hopefully feel a lot more fair than the current state of things. The one bit of possible difficulty on your part will (potentially) be upkeep with any changes that make it in between now and the branch off; it's my hope, though, that this makes for a decent compromise on the whole.

How does that sound? If that's all good, I'll go ahead and pull the trigger.
