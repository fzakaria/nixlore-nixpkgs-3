From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 10:26:32 +0000
Message-ID: <82920.c616457205@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616457205
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your information, I've been working on a prosody module revamp
lately. It exposes the mucs and the TLS config in a clean way. It will
probably make things easier for this PR.

https://github.com/NinjaTrappeur/nixpkgs/commit/aca7d71fba98c60d5db0d5436d641e9ff30b3f42

I'm doing that on my spare time: it's hard to give a ETA. That being
said, I re-wrote the nixos test yesterday night. This was the last major
thing to do, I'm pretty close to open a PR for that. It will probably
happen during this week (again, not a hard deadline, it might slip).

I agree with flokli regarding the self-signed certificates: we should
allow users to provision the XMPP endpoints with a ACME certificate,
that's a totally reasonable thing to expect. We have a whole
infrastructure making easy to generate those in nixpkgs, we probably
want to leverage that here.

I'm a bit worried about the long term maintainance of this module.
Writing a nixos VM test would make maintainance *much* easier. That
being said, it's probably easier said than done. I'm not sure how to
proceed to test the actual webrtc conference :/

There are a lot of moving interconnected parts in this PR. I'm also
quite worried about the inter-modules weirdness we could end up
encountering in a real world server setup.

That being said, most of this complexity is coming from Jitsi itself
and is unrelated with this PR. I'm not sure how to fix that and reduce
this complexity.
