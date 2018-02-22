From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Thu, 22 Feb 2018 04:35:05 +0000
Message-ID: <35292.c367564855@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367564855
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is either of

- no sound by default,
- running pulseaudio by default - a daemon that provides no useful services to 99.999999% of the users,

sensible?

Can please someone explain to me why do want to shove one of the ugliest pieces of code I ever seen down everyones' throats?

Lets say you are in that 0.00000001% of the users that need pulseaudio. Why do you want make everyone else to disable it?

Seriously, I see no other explanation behind this flush of PRs pushing pulseaudio down our throats except for trolling or malice (just search the nixpkgs issues, I spend so much time debating this issue that I start to wonder if it's all a conspiracy to prevent me from doing any useful work).

Are you from the Stasi? Does it have a zero day you want everyone to have? Seriously, what is the point?

You want software mixing? It works with ALSA. You want per-application volume? It works with ALSA. You want bluetooth? It works with ALSA. You want output switching? It works with ALSA. You want firefox? It works with ALSA. You want firefox with WebRTC? It works perfectly with ALSA via `apulse`/`libpressureaudio`. The only thing PulseAudio does ALSA currently doesn't is _dynamic_ output switching, and, surprise-surprise, PulseAudio sucks at doing that too (compared, for example, to jackd, which can not only sound switch with _zero_ latency and _no_ hiccups, but it can also do dynamic MIDI stream switching at the same time).

I see no sensible reason to have `hardware.sound.pulseaudio` at all, let alone to enable it by default.

But assuming there are non-malicious people that actually want it, what I think is a sensible way to proceed with pulseaudio (again, except for just removing it) is to treat it as we treat `libOpenGL`: we should link against `libpressureaudio` by default (like we link against `mesa` by default) and allow overriding it with the Poettering's `libpulseaudio` at runtime with `LD_LIBRARY_PATH`.

That would be sensible. You wouldn't link against this security nightmare, nor would you run it by default, nor would you drag all its deps by default, but if you do need it for some reason I can't imagine, `hardware.sound.pulseaudio` would be able to set your `LD_LIBRARY_PATH` for you.

This PR is not sensible. Sorry to inform you, but this PR gone from a stupid idea discussed at least four times before straight to the realm of mental-institution-level-of-crazy with "lets have no sound by default". I see a point of not enabling X11 by default: it's another daemon you have to run, not everyone need it. What is the point of disabling ALSA by default? Under Linux its free. You don't have to do _anything_ to have sound under Linux. You want to actually disable sound by default? Disable ALSA in the kernel config by default. That would actually increase security be default (but will make almost everyone to compile their own kernel).

So, maybe no actual sound by default is a bit to much, right? But you do still want PulseAudio by default, right? I have another wonderful idea for you!

I propose we run `screen` instead of `getty` on bare ttys by default. All modern applications require a ttys and you can only have so many virtual ttys provided by the kernel, so we should run a daemon to do proper tty software mixing by default. `screen` is the de-facto standard for that, all other distros have it, all terminal emulators support it, so lets wrap all our ttys into screen by default and solve all the pesky `TERM` and `termcap` issues for free at the same time. People like software mixing by default, right? Don't worry, if you have a display, not just a serial line, connected to your computer and want to run X11 on it, of course, you could still easily disable all of that.
