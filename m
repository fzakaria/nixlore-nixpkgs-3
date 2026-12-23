From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: stop OCR after matching text
Date: Wed, 23 Dec 2026 17:23:53 +0000
Message-ID: <543115.c8002024445@nixpkgs.nixlore.dev>
In-Reply-To: <543115@nixpkgs.nixlore.dev>
References: <543115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543115#issuecomment-8002024445
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess generally I think this is the right direction to go into.
Awaiting all variants before asserting is indeed lethal to performance, as your numbers do show.

> And while I have your attention: Another optimization we can consider is - OCR can be avoided if the image was already processed, so that if nothing changed, we don't spend cycles re-OCRing the same thing

I think this makes perfect sense.
The question about delayed screenshots I had was why we're redoing the OCR rather than snapshotting the screenshot (i.e. `foo.png` -> `foo-<id>.png`).
Then we can also see if `foo-<id>png` and th enext screenshot have matching checksums.

> Additionally, a screenshot can be taken before a UI update is rendered,
so also race raw OCR from fresh screenshots after 1, 2, and 4 seconds.

So, this is about delayed screenshots, right? My current understanding is that we redo OCR without image transformation before trying expensive transformations.

This is an optimization to catch UI updates before doing expensive transformations, right?
To me this sounds like a case where we should expose a knob "turn off all the transformations". IMHO switching between an updated image & a screenshot from a few seconds ago to determine content seems pretty unintuitive to me from an end-user perspective.

We could call this knob `fast_mode` and I'm sure people will be curious to try it out ;-)

> I'd like your thoughts on this optimization

I'm having a bit the feeling that this is a hand-rolled variant of `asyncio.as_completed` + a context-manager that cancels each coroutine once you leave the loop.

I'm having rough ideas of how asyncification of a test-driver could look like and this might be something we could isolate even by wrapping the async code in `asyncio.run()`. But don't take this as "you have to do this" and more as impulse and I'm curious what you think of this.
