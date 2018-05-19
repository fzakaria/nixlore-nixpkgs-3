From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Sat, 19 May 2018 15:15:45 +0000
Message-ID: <5632.c390411706@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-390411706
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this doesn't derail the discussion, but even after setting flat-volumes, I was sometimes getting ridiculous volume changes.  It turned out to be pulse ["merging" volume controls](https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/PulseAudioStoleMyVolumes/).

Specifically, for historical reasons (an old laptop where having either Master or PCM volumes at 100% resulted in clipping), I manage my volume with an script wrapping amixer that adjusts PCM up or down a notch, and then sets Master to a matching volume. (E.g., if PCM is at 62%, volume-down nudges PCM down to 60%, and sets Master to 60%).  But with this "feature", pulseaudio will, at apparently random times, merge the volumes and set PCM up to 100% and Master to, say 27% to balance it out, resulting in no (perceptible) change to volume.  The next time I adjust my volume manually, PCM is at 100%, so Master is also set to 100% or thereabouts, resulting in unpleasant loudness.

I don't know if anyone else is running into this, but the only documentation I could find is the above-linked pulseaudio FAQ, a [stack overflow post](https://askubuntu.com/questions/32383/adjust-pcm-volume) and similar one-offs.  It turns out there's also decent documentation in [the source](https://github.com/pulseaudio/pulseaudio/blob/master/src/modules/alsa/mixer/paths/analog-output.conf.common#L31), but it's not too easy to find.

I couldn't get any of the config fixes to work; I don't know if I'm using them wrong, they're broken, or I just didn't do the configuration right starting from NixOS's minimal setup.  But since I had the workaround to just use Master in my own volume adjustments, that's much easier.

But if other people are running into this, it may be worth adding some configuration options or examples in nixpkgs to support this use case.  (And if so, discussion should probably move to its own issue, not here...)
