From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip-up.target won't be activated in nixos-containers
Date: Tue, 03 May 2016 02:50:15 +0000
Message-ID: <14314.c216423553@nixpkgs.nixlore.dev>
In-Reply-To: <14314@nixpkgs.nixlore.dev>
References: <14314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14314#issuecomment-216423553
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/) may answer your question.

> What is the correct, universal target for services that require ip connectivity?
> If Unit A cannot live without connectivity: Requires=network-online.target so it is also stopped when connectivity is lost and After=network-online.target to delay activation until connectivity is available.

If the unit should only be pulled in when the network stack is activated, WantedBy=network.target is probably the right decision, so ip-up.target may have been the wrong choice in the first place.
To allow clean termination of connections on shutdown After=network.target may also be useful.

Should we remove ip-up.target completely in favor of the standard network-online.target?
