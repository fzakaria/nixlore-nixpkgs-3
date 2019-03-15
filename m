From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 16:08:49 +0000
Message-ID: <56720.c473346313@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-473346313
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd personally be very cautious regarding the unified frontend to both databases, as whatever differences the two databases have or will develop in the future might bite us, similar to the issues with `networking.interfaces` backed by either systemd-networkd or the scripted backend.
> 
> I'd focus more on two separate, well-designed frontends for each database type, but them being as similar as possible, and think later whether we can combine those interfaces under a common umbrella somehow. Though I have to say I don't have enough postgresql experience to really be able to tell how different they behave, might work out well in this specific case.

Hmm... That is a really good point. A little convenience now might end up as a huge pain later. Thanks for mentioning.
