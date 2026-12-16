From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Wed, 16 Dec 2026 18:42:02 +0000
Message-ID: <600743.c7781755418@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7781755418
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sophiebsw

> I am willing to help maintain it, though I've been busy at the moment so I don't know if I could make meaningful contributions at present. But I would be interested in helping resolve issues in the future assuming I do have time.

No worries, I'll add you to the maintainer list and you can just jump in whenever you have time

> I support your plan to make it the main `discord` package and move the electron app to an alternate name (would you include an evaluation warning of the change in advance? I'm not super familiar with this). Would you introduce the `discord-electron` (or whatever you decide on) alias in advance and eventually just change the main discord package to be an alias of `discord-phoenix`?

I've been thinking between `discord-electron` and `discord-legacy`, and I'm _leaning_ towards `discord-electron` since it makes it clear which client it is and we don't really know ***for sure*** what will happen to the Electron version yet (most likely it'll get deprecated later in 2027)

After this PR gets merged, I'm thinking of opening a follow up PR to introduce `discord-electron` and make `pkgs.discord` an alias to it, while leaving `discord-phoenix` as is for now. Then, once Discord officially makes Phoenix the main download, I'll open a PR to switch `pkgs.discord` over to Phoenix, and yeah, I'll definitely include an eval warning for the change
