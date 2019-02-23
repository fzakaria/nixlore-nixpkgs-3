From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Sat, 23 Feb 2019 17:22:29 +0000
Message-ID: <56167.c466670768@nixpkgs.nixlore.dev>
In-Reply-To: <56167@nixpkgs.nixlore.dev>
References: <56167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167#issuecomment-466670768
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And pulseaudio is pretty much default on many distros, not all, but many. And most users do expect pulseaudio to be there.

IMHO most users expect audio to be working, not some specific daemon to be running.

> And iirc, there's things that depend on pulseaudio that I guess don't work with alsa nowadays, so not having pulseaudio would break that showcase a bit.
>
> For example: https://bugzilla.mozilla.org/show_bug.cgi?id=1345661
>
> Firefox doesn't seem to work that well without pulseaudio. ...

The bug in question is an issue with the official build of Firefox where they just hard-disable ALSA backend for "reasons". In nixpkgs we build Firefox with both ALSA and PulseAudio by default. AFAIK both work. Some people reported "choppy WebRTC audio" with ALSA backend before, but others reported the same with PA, so I'm not convinced only one of them should be preferred.

In any case, if Firefox ever completely drops ALSA backend all we would need to do is wrap it with `apulse` in `wrapFirefox` to get the ALSA playback back.

> And with an ALSA only system I'd suspect that that wouldn't work.

Did you actually test it? Personally, I'm running with libpulse overriden with libcardiacarrest (so that I won't ever run any PulseAudio code even by accident), i.e. I'm pretty certain I don't have a single bit of PA on my machine, yet I have no issues with sound in Firefox over ALSA.
