From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Wed, 13 Sep 2017 00:19:37 +0000
Message-ID: <29250.c329021135@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-329021135
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aristid Breitkreuz <notifications@github.com> writes:

> Pulseaudio also supports some other things that ALSA doesn't, like
> Bluetooth Audio support (not sure how well that works right now, been
> a while since I've had a Bluetooth headset)

False. Bluez4 used ALSA directly, Bluez5 provides a generic interface
for sound streaming. PulseAudio uses it. ALSA has a plugin too
https://github.com/Arkq/bluez-alsa

> and I've generally had the impression that it's better supported by
> applications nowadays - like @7c6f434c alludes to.

It's true that there are some crazy people (like Skype developers and,
most recently, Mozilla) that really want you to run PulseAudio for some
reason. The problem is that they give no rational technical reasons for
it while there are serious reasons against it (see below).

Systemd, Dbus and Avahi have exactly the same problem. And are shoved
down your throat exactly the same way ("Pst! Hey! Hey! Boy, am I seeing
you using physlock (ntpd) with systemd? Didn't you know systemd has its
own screen locker (timesyncd) already? What? You don't like it? You
know, funny thing, utmp (ntp) is depricated now. You know, actually, its
so old and outdated we completely removed the support for it (we made
timesyncd impossible to disable). Does physlock (ntp) still work? No?
Perfect! Ehem. I mean, we are always working hard to improve the Linux
software ecosystem. Thank you for your support!")

I have no other explanation for this except there exists The Church of
Poettering (if you didn't know: he is the primary author of all of those
daemons) that holds secret meetings where they plan how to spoil all
usable OSS software in the most gruesome way possible and how to
infiltrate other OSS projects to help in that noble goal.

They also do a lot of preaching of false facts like "libpulse is easier
to use that alsaLib" (subjective, if you don't like the generality of
alsaLib API use libao instead) and "libpulse is more stable than
alsaLib" (provably false) and similar.

Now to the falseness.

    $ cd nixpkgs/pkgs
    $ ag alsaLib | cut -d ':' -f1 | sort | uniq > alsa
    $ ag libpulse | cut -d ':' -f1 | sort | uniq > pulse
    $ cat alsa pulse | sort | uniq -d > both
    $ wc -l alsa pulse both
      272 alsa
      139 pulse
       87 both

So, ~185 expressions mentioning ALSA without libpulse, ~52 expressions
mentioning libpulse without ALSA. I think we have a clear winner in
"better supported by applications" category.

Next, PulseAudio is demonstrably worse for applications.

* ALSA just works.
* PulseAudio plays audio using ALSA.
* Its provides a useless level of abstraction because 99.9% of things
  PulseAudio does can be done via pure ALSA (as demonstrated by my
  previous messages). And you probably don't even want the last 0.01%.
  But if you do want it, PulseAudio is the worst thing you can use for
  that.

Because:

* As with most Poettering inventions, it has shitty API and provides a
  high attack surface.
    * I don't want my system to be hijacked from a browser via
      JavaScript Audio API. Thanks but no thanks.
* As most Poettering inventions, it's highly inefficient and eats CPU
  cycles.
    * Last time I looked at the source it introduced latency by ignoring
      hardware audiobuffer size and copied frames around the most
      inefficient way possible. (I heard they tried to fix that, but I
      haven't checked since.) As a consequence, it dropped frames from
      time to time.
* As most Poettering inventions, it only works well for orthodox system
  setups. Anything Poettering doesn't use you shouldn't even think of
  using.
    * Last time I looked, it resampled everything. ALSA changes sampling rate
      of the hardware when possible (in ALSA the sample rate of the first client
      wins, which is not ideal, having priorities would be better, but
      still, ALSA potentially butchers sounds of all but the first client,
      while PulseAudio butchers everything). As a consequence, lossless
      music is completely useless with PulseAudio (unless your FLACs are of
      the sample rate Poettering uses).

> And dynamic source/sink switching is not an exotic feature at all.

* Did you use it today? This week? Month? Year? Anytime? I mean, the
  part ALSA can't do. Do you seriously need to constantly switch between
  sinks in a program that doesn't support it natively, but there's just
  no way you can restart it with a different env? What is your use case?

Anyway. I'm not claiming that. I'm only claiming that

* ALSA can do all the useful parts.
* PulseAudio implements that feature in the most horrible way possible.
  Its unusable for anything except watching YouTube videos (YouTube
  butchers the sound anyway).
* If you do use dynamic audio/MIDI source/sink switching and/or LADSPA
  effect chains why, again, are you not using JACK which can do all of
  that (can PulseAudio do midi? both ALSA and JACK can), actually works
  as you would expect without dropping frames, introducing seconds of
  latency (on long effect chains), resampling, and is better supported
  by pro-audio software?

> Besides, @oxij - this PR is only about changing the default, nothing
> would prevent you from disabling it.

Yeah, right, let's promote the thing that's insecure, laggy, butchers
sound and makes multi-user systems with sound hard (and secure
multi-user systems with sound impossible) to _the default_, because The
Church of Poettering says so. Thanks, but no thanks.
