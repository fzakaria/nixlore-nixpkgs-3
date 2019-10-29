From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Tue, 29 Oct 2019 15:40:54 +0000
Message-ID: <72126.c547486047@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-547486047
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the goal of this PR was to try and shock the team in to choosing a different option of how to manage firefox on 19.09?

Kind of, yes.

We need to have the stable package discussion and what packages we are willing to maintain there and what updates are "allowed". The practice I proposed in the initial Firefox70 bump had been going on for a few releases without much pain. Now people consider it to be an issue (probably rightful?).

IMO this is way broader then just Firefox.

I also think that we do not have to be as strict on this as e.g. Debian as we have the proper tooling to do recompilation and thus can care a lot less about ABI stability. Of course it still must remain stable. But probably not stale.

If someone has the required energy and time we should eventually have a RFC on the topic of stable releases and version stability that we "guarantee".

Regarding the issue here: I'd really like RMs to chip on those topics regarding their release. We can provide them with all technical details regarding what will probably happen either way but they should be the people in charge of rolling the dice. Given that that happens in a reasonable amount of time and there is no need of rush…

Personally I liked having a current stable Firefox on stable NixOS despite being a lot of work. While the ESR releases are available they aren't really what regular users expect in my experience. I have mixed feeling about the binary releases. They are less tailored for our systems but might just run well enough. Running those on my machine effectively means executing some random binary that someone from Mozilla produced without any (ongoing) proof (on our part) that we can reproduce them from the source. Using the source built version is IMO preferable. The `firefox-bin` version is also `unfree` as per our packaging. That is yet another hoop users would have to jump through. That being said ESRs are probably fine for things like live images that just serve the purpose of installing NixOS…

The up- & downgrades should work fine within our Firefox releases. We are telling FFX to ignore / disable downgrade protections in our wrapper scripts.
