From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 18:36:52 +0000
Message-ID: <25077.c298186608@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298186608
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is clear that Firefox is going to drop any support for ALSA real soon

What? Source? They did drop it to being off by default with much drama,
but this would be just too crazy. ALSA's API is stable, there should be
zero maintenance for that part of XUL.

Anyway, if they do I'm sure TorBrowser guys would revert that change and
we can just plunder their patch.

> now, so I wrote a few scripts to make sure PulseAudio is launched when 
> Firefox is, and I was relieved that normal ALSA-using software like 
> MPlayer doesn't suffer.
>
> (I do not run mainline NixOS purely because systemd breaks parts of my
> desired workflow)

Ironic. PulseAudio breaks parts of my desired workflow too
(kinda-pro-audio setup), should I stop running NixOS too?

(Btw, what do you run?)

> The problem is that PulseAudio — like all software by this author — is
> a moving target with unpredictable API changes.

Also, it doesn't work too well with other pro-audio software, adds
perceptible latency and stutter.

> For example, to make apulse work wiht Firefox you need to implement
> some more random libpulseaudio functions (we do have apulse in
> NixPkgs, but it is not enough to run Firefox default build, and I
> haven't found any fork of apulse that would be large enough).

Which is why Mozilla has resources to maintain PulseAudio module, but
has no resources to maintain ALSA module? Hmm...

I propose a better solution: just disable PulseAudio by default for
everything and wrap Skype and other PA-only stuff with `apulse` by
default. Suddenly, everything magically works by default.
