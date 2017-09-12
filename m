From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Tue, 12 Sep 2017 01:47:34 +0000
Message-ID: <29250.c328707338@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-328707338
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely don't want this laggy piece of shit at all on any of my
systems.

This was discussed multiple times and rejected. Just search the issues.

TL;DR You don't want PulseAudio by default too.

ALSA requires _NO SETUP_ on systems with one sound card.

Placing

~~~~
defaults.pcm.card "name"
defaults.ctl.card "name"
~~~~

(see `aplay -l` for names) into /etc/asound.conf solves it for the rest
99%.

If your sound card needs special setup default ALSA configs don't
provide PulseAudio will need you to configure it too since it, surprise,
will play audio _USING ALSA_.

See `/nix/store/*-alsa-lib-*/share/alsa` if you want more features (like
device remapping, rate resample and any other stuff you will never ever
actually use for more than a day) or just want to know how it works and
what it can do (fun fact: ALSA has a LISP interpreter inside, you can do
almost anything you want with it).

The only legit thing you can't make it do with any config or LISP code
is dynamic input/output switching without application restart. That's a
library API limit. But this is only useful for pro audio setup you
perform on. And you want to use JACK for that, not PulseAudio,
PulseAudio will eat your frames.

Also, ALSA doesn't listen on any network interfaces (which is a good
thing). This is the only use case for PulseAudio I know of: sound over
network. You can use JACK for that too, but sound other network will lag
anyway, so PulseAudio is probably ok for that.
