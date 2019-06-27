From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix documentation
Date: Thu, 27 Jun 2019 17:21:04 +0000
Message-ID: <63639.c506436161@nixpkgs.nixlore.dev>
In-Reply-To: <63639@nixpkgs.nixlore.dev>
References: <63639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63639#issuecomment-506436161
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird. I've just checked my configuration, and in stuff that should concern synapse, the differences are:
* I set the `virtualHosts.*.listen` option so that nginx listens on only one of my two IPs
* I add `proxyWebsockets = true` alongside `proxyPass = "..."` (not sure it's required but it was there since a long time ago, so I guess it may be useful for _something_, and shouldn't break stuff
* I use ipv4 localhost instead of ipv6, both in `proxyPass` and in `matrix-synapse.listeners.0.bind_address` (old-fashioned me)
* I have `matrix-synapse.public_baseurl` set

None of these should, AFAIU, be able to change the observable behavior. At this stage I can see little options other than some weird upstream bug that I don't have time to track for now.

@peterhoeg Can I ask you to test on your server with the `/_matrix` addition? If it works for you too maybe it's better to just document the way that appears to work for everyone until the “why” can be sorted out?
