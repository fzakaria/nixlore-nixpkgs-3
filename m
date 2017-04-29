From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 20:28:56 +0000
Message-ID: <25077.c298192649@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298192649
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> It is clear that Firefox is going to drop any support for ALSA real soon
>
>What? Source? They did drop it to being off by default with much drama,

This is just extrapolation from the past track record. It is not that
rare that they break compatibility in some parts of the browser, and if
they go far enough to break by default, they usually break it in a way
that is hard to reverse after some more time.

>but this would be just too crazy. ALSA's API is stable, there should be
>zero maintenance for that part of XUL.

I think they have a plan to do some rewrite that changes intra-XUL APIs;
at least that seemed to be the most coherent available explanation why
would they switch off ALSA by default in the first place.

>> (I do not run mainline NixOS purely because systemd breaks parts of my
>> desired workflow)
>
>Ironic. PulseAudio breaks parts of my desired workflow too
>(kinda-pro-audio setup), should I stop running NixOS too?

Well, I have personal interest that enough people use NixPkgs, as for
_mainline_ NixOS I am sure you (SLNOS) will diverge with it at some
point…

>(Btw, what do you run?)

I just take NixPkgs, use NixOS config/runner script export for the
services that are anonying to set up manually (X.org, CUPS…), and write
the bootscripts by hand. In the current iteration this happens to 
include a non-trivial amount of Common Lisp, but the busybox version 
worked mostly fine, too. When boot time is dominated by mounting all the
filesystems from a HDD, writing bootscripts is just too easy…

Speaking of what to use — I agree with your point in the FF PR about 
running browsers in separate UIDs; I would actually prefer running
different browser windows in separate UIDs, but some changes in Gecko
break SlimerJS, I am not sure if there are more breaking changes to 
come, and a new Firefox instance with a fresh profile takes some time to
start. Is there any better way to do lightweight Gecko than what
SlimerJS does (using WebKit and Blink seems to be a contribution to the
establishment of «IE 6.0» 2.0, which I would prefer to avoid)? Or maybe
I just miss a way to build a Firefox instance with heavy-at-start-up 
features removed.

>> The problem is that PulseAudio — like all software by this author — is
>> a moving target with unpredictable API changes.
>
>Also, it doesn't work too well with other pro-audio software, adds
>perceptible latency and stutter.

Erm, does running something through PulseAudio add stutter to normal
software that bypasses PulseAudio? (I cannot exclude that, but my 
experience is not that bad).

>> For example, to make apulse work wiht Firefox you need to implement
>> some more random libpulseaudio functions (we do have apulse in
>> NixPkgs, but it is not enough to run Firefox default build, and I
>> haven't found any fork of apulse that would be large enough).
>
>Which is why Mozilla has resources to maintain PulseAudio module, but
>has no resources to maintain ALSA module? Hmm...

Here I honestly don't understand your surprise: using random stuff from
a large API can make it easier to throw together a somewhat working 
audio subsystem.

>I propose a better solution: just disable PulseAudio by default for
>everything and wrap Skype and other PA-only stuff with `apulse` by
>default. Suddenly, everything magically works by default.

No magic — `apulse` is abandoned, so there are many PA API functions to
add to it…
