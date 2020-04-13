From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 13 Apr 2020 15:45:33 +0000
Message-ID: <82920.c612955629@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-612955629
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @georgyo Out of curiosity, why do you find using a TURN server preferable to using the videobridge? Jitsi should already fallback to the bridge if STUN doesn't work.

Yes, it is possible I don't 't need it. I did notice that jitsi does not default to using p2p for 1-on-1 connections. You must at least enable p2p and specify stun servers. 

I started yak shaving. The same server I am running this on is also running matrix, which does require a TURN server. It seemed logical to use the same turn server for jitsi as matrix. 

But since as soon as third party joins it must go though the video bridge anyway, you are right that TURN is not providing all that much value. 

Still, googling for jitsi and p2p all heavily suggest that a turn server is good.
