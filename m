From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Fri, 01 Jan 2027 05:32:17 +0000
Message-ID: <69414.c8274014847@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-8274014847
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101053217.F2Xs-CXluCfoLkwNZ5rpUNpmAqGUJIITs_HqZCQRJCM@z>

Hey @esp0xdeadbeef, thank you for pinging me. I wasn't sure if I would say anything, but your tone in that message is rather troubling to me. Putting aside the fact that it's AI generated and thus violates our policy, it felt kinda demanding in a way I don't appreciate. I would ask you to please consider that in the future when writing comments.

Anyway, with that out of the way, I'm going to spend some time soon reading up on all of this and the RFC. I'm new to maintaining the container module and have been mostly distracted by other pursuits, so I don't really have a great handle on everything that happens yet. In particular, I didn't even have a good sense that nixos containers in this form were supposed to be legacy or deprecated, but I'm not sure if that's a failure of understanding on my part or in the documentation.

In general, though, I think any form of migration effort, even incrementally like just switching to networkd, is going to be quite challenging. These containers can be used in a lot of situations and in a lot of different ways, and it feels like the whole stack will surely be quite fragile to touch in any non-trivial way while preserving behavior like currently exists. The dramatic differences between imperative and declarative in particular are troublesome. I expect that's why reviews are generally not forthcoming in this area.

That's not to say it's not worth trying and continuing past PRs, just an explanation of why I think this is a slow moving and prone to stalling area. I will try to read up and be a bit more involved.
