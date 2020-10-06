From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Tue, 06 Oct 2020 01:44:30 +0000
Message-ID: <82263.c703979766@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-703979766
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the promised improved version of #84401 which adds 3.8 and 3.7 builds with the turn on and off features via an `gnuradio.override { features = {}; };`: https://github.com/NixOS/nixpkgs/pull/99685

I've also made sure all reverse deps build and changes to their inputs are unavoidable. Some other changes required are not included in that PR, to ease the review.

The PR also introduces a new `wrapper.nix` that acts as an external wrapper, hence this fixes issues such as https://github.com/NixOS/nixpkgs/issues/87510 - making `gnuradio-companion` work again.

Upcoming changes should be:

- Put all `gr-` plugins in a separate attrset.
- Update all plugins to build with either gnuradio 3.7/3.8 (use an outdated version if it's 3.7 being built with).
- Cosnider upgrading `qradiolink` with 3.8 and osmosdr built with 3.8.
- Update gqrx to build with 3.8 and qradiolink if possible (https://github.com/qradiolink/qradiolink/issues/67) .

qradiolink can't be built with 3.8 yet (https://github.com/qradiolink/qradiolink/issues/67) and gqrx can, but gqrx needs osmosdr and it's osmosdr should be built with the same 3.8 gnuradio, so this is not taken care of at the moment.
