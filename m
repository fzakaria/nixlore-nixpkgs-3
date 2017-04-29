From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 21:25:02 +0000
Message-ID: <25077.c298195547@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298195547
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>What? Source? They did drop it to being off by default with much drama,
>
> This is just extrapolation from the past track record. It is not that
> rare that they break compatibility in some parts of the browser, and if
> they go far enough to break by default, they usually break it in a way
> that is hard to reverse after some more time.
>
> ...

Not broken yet. Can be reverted or apulse can be patched when and if
they break it.

> No magic — `apulse` is abandoned, so there are many PA API functions to
> add to it…

They say it works for Skype: https://bbs.archlinux.org/viewtopic.php?id=187258
Firefox still has ALSA.
Everything else I know of uses ALSA.

I see no blockers here.

>>Also, it doesn't work too well with other pro-audio software, adds
>>perceptible latency and stutter.
>
> Erm, does running something through PulseAudio add stutter to normal
> software that bypasses PulseAudio? (I cannot exclude that, but my 
> experience is not that bad).

Yes, it happens. It depends on hardware, apparently. My main concern is
latency, though.

> Well, I have personal interest that enough people use NixPkgs, as for
> _mainline_ NixOS I am sure you (SLNOS) will diverge with it at some
> point…

I still bear some naive hope that we will be able to merge most of SLNOS
into nixos. Surely, we have some radical patches that would probably
never get merged upstream (like ungoogling, just grep nixos for
"8.8.8.8", there is some serious Google-propaganda there), so we don't
even PR them. But most stuff, naively, should be ok.

And when we assemble enough of cool rejected stuff in one place people
won't be able to ignore it, because they will want it. That's the master
plan. AHAHAHAHA! ahem.

>>(Btw, what do you run?)
>
> I just take NixPkgs, use NixOS config/runner script export for the
> services that are anonying to set up manually (X.org, CUPS…), and write
> the bootscripts by hand. In the current iteration this happens to 
> include a non-trivial amount of Common Lisp, but the busybox version 
> worked mostly fine, too. When boot time is dominated by mounting all the
> filesystems from a HDD, writing bootscripts is just too easy…

Heh, nice. Can I see those scripts anywhere? I feel like there could be
something useful for SLNOS in them.
