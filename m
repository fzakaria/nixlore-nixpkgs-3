From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `sound.volumeStep` config option
Date: Tue, 01 Nov 2016 22:29:09 +0000
Message-ID: <20020.c257718390@nixpkgs.nixlore.dev>
In-Reply-To: <20020@nixpkgs.nixlore.dev>
References: <20020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20020#issuecomment-257718390
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco Dolstra notifications@github.com writes:

> ... IMHO that sort of thing belong in the desktop environment, not in
> the global NixOS configuration.

I disagree. IMHO media keys should work from bare ttys (because they
can, also what about all the headless "music box" PCs (I happen to have
one)?).

> It's not even clear how this interacts with e.g.PulseAudio, multiple sound devices, per-application volume settings etc. So let's not add to it.

I agree, however, that the name is misleading in that context. I should
have named it `sound.alsa.enableMediaKeys` and implemented
`sound.alsa.config` (which would put stuff into `/etc/asound.conf`).

> PulseAudio

That code is for alsa, as described above.

> multiple sound devices

It does the right thing by controlling the Master volume of the default
sound device. People with multiple audio cards should configure their
`alsa.conf`s anyway.

> per-application volume settings 

Not supported in alsa, AFAIK.
