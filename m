From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 08 Jun 2019 22:06:23 +0000
Message-ID: <62864.c500168710@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-500168710
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that we would gain much from factorising those modules.
There's not much in common between all of those, all the bridges having their particularities, being written in different languages, requiring some particular preStart step for some, having different default configuration keys to merge, environment fixes, etc. Adding a layer here might add more complexity and hurt flexibility instead.

I'm not sure either... I like the approach of the prometheus exporters module which did a pretty great job at generalising the integration of prometheus exporters without loosing the needed flexibility.

But as I said, this is out of scope here, I was interested in your opinion, but I'll wait with this until we have some more modules for new bridges ready :)

> That said, I think that we should find a way to decouple those application services from the Matrix homeserver implementation, as new official and third party homeservers may arrive sooner or later 
(Dendrite, Ruma, Construct to name a few).

Haven't looked at those yet, so I'm afraid I can't say too much about this. I guess that such a registry could contain an attribute set per HS with bridges to use and each bridge module defines which HS to use by an option, right?

> The Slack appservice seemed completely broken last time I've tried.
I'll see what I can do, but since I've moved my company away from Slack it's not on my priority list anymore.

Unfortunately I had a pretty similar impression.

But no hurries here, I mainly wanted to ensure that we don't do the same work simultaneously. I don't expect you to package the slack integration, especially if it's not relevant for you anymore.
