From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 18:29:34 +0000
Message-ID: <35041.c366319431@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366319431
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not acceptable since it causes unnecessary rebuilds, as discussed above.

Yes, can I see why bf426ad5451f61ac81d1fd2b66dc244291dfe175 is a bad idea.

I don't see what is your argument against the rest.

Apps that can use both ALSA and pulseaudio generally don't need libpulseaudio even when you run pulseaudio daemon. They'll happily play sound through ALSA and pulseaudio daemon will happily take its audio from ALSA.

hardware.pulseaudio disabled? You get sound via ALSA.
hardware.pulseaudio enabled? You get sound via ALSA -> pulseaudio adapter.

Why do we need to build anything with libpulseaudio again? (Except some apps by crazy people which should be resolved on case-by-case basis.)

A single rebuild required to change those options to `false` is not an argument.
