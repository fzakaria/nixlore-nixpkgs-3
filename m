From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 13 Apr 2020 16:29:51 +0000
Message-ID: <82920.c612975195@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-612975195
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgyo Jitsi _does_ default to P2P for 1-on-1 connections. Both that option and STUN servers are present in the default config which this module uses: https://github.com/jitsi/jitsi-meet/blob/master/config.js#L337

What you've probably run into is that P2P is impossible if both parties are behind a symmetric NAT. As part of ICE, the client detects that a direct P2P communication is impossible and will fall back to using the videobridge, as it would for a call with more than two people. If you have a TURN relay available, it will use that instead, before declaring P2P a failure.

A TURN server does essentially the same thing a videobridge does: rather than connecting two clients together, all their traffic passes through the TURN relay. I don't really see the benefit of running a TURN server (with the security/abuse risks that implies) while the bridge performs exactly the same function.

The only thing I'd note is that presently, a TURN relay will preserve E2EE which the bridge will not. However, that's being worked on too: https://jitsi.org/news/e2ee/ and since WebRTC does not provide authentication, the security benefit is marginal anyway.

All of which is to say I don't think it's a very worthwhile idea to add coturn integration into the jitsi module, but if you still think it's something you want it could be added (after this PR) with a warning in the docs.
