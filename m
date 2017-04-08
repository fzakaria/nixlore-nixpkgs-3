From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 15:25:35 +0000
Message-ID: <24708.c292724927@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292724927
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you're right that I could've put up some data. The way I was thinking about this was admittedly less useful on a broadly available bug tracker, and assumed knowledge on the part of certain recipients. If you notice above, I highlighted specifically a few people that I know have experience with this particular expression. I had a hypothesis and figured it would be easier to rely on their experience with the expression rather than spend several hours of my day experimenting with it. Indeed, we see above that @vcunat adds some useful information that `gfortran` can probably be shared trivially, based on his knowledge from working with it.

When each individual build ends up taking at least a couple of hours, I figured it would a better use of everyone's time to just ping people who probably knew off the top of their head, rather than bother "making a big case" for why this was the right or wrong thing to do. If I knew for sure, I'd probably just make the change myself.

I'm not saying that I should be exempt from the rules. I'm saying that you're referencing a rule that doesn't really exist. Sure, it's always better to file issues with as much concrete information as possible, but given the extensive shared context between various team members, in many cases it seems easier for me to rely on that. In an ideal world that wouldn't happen but we're all doing this in our free time and this seemed like a better trade-off. To put it differently, given scarce time, these feel like the options to me:

1. I have this thought (that the structure of the `gcc` expression is doing a lot of unnecessary work), but keep it to myself because I don't have (or am unwilling to spend) time to build a watertight case for it.
2. I have this thought and spend hours of my time figuring it out, either leading to an improvement in the expression or leading to nothing, which means I just wasted several hours of time.
3. I do what I did above, which is to throw a quick thought out to the community to see what others think. That takes a few minutes of my time and asks experts in this area to voluntarily contribute a few minutes of their time to chime in. If they say it sounds promising, I (or someone else) can invest more time into actually improving the expression.

It sounds like you're advocating #1. Either way, if you'd like to take this to the broader community, may I suggest the mailing list? I'd really prefer this issue not to be bogged down with meta-issues, since I do actually care about what I'm asking about in here.
