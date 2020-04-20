From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 11:10:07 +0000
Message-ID: <82920.c616480500@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616480500
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArdaXi 
> I think that first it would help to have the videobridge split out into a separate module.

My plan is to add `config.services.jitsi-meet.videobridge.enable` and another option to configure connections to XMPP server(s). Was considering putting videobridge as well as jicofo under their own attributes under `config.services`, however the way it is now makes it easier to set up the single host configuration most people probably want. What do you think?

@NinjaTrappeur that looks good, I'll be happy to rebase this module on top of your changes!

Re ACME certs, the plan was to add the support in future PR but I guess it can fit in this one. Regarding tests, I have no clue how to test anything more than that the services start and web application is reachable:(

Btw I'm also working on this on my spare time, if this doesn't belong to nixpkgs then please let me know sooner rather than later.
