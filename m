From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Thu, 22 Feb 2018 15:20:20 +0000
Message-ID: <35292.c367714173@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367714173
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Franz Pletz <notifications@github.com> writes:

> Could we please stop with this religious and condescending discussion style and agree that we have users that want ALSA xor Pulseaudio and try to reach a consensus that works for everyone?

If PA camp will properly answer to the raised counterarguments I'm ok with discussing this in a mild no-rage style.

My biggest problem with the PA camp is that it ignores technical arguments and goes straight to

> The reality is that most NixOS desktop users counting by the votes in all the PRs and issues that are linked here are using Pulseaudio.

or similar. The minimal understanding of statistics shows that this is not a valid argument (systems without problems, like ALSA, simply produce no issues).
Same goes for Firefox data on builds with and without PulseAudio (submission of telemetry and PulseAudio builtin are not independent variables).

Take those misunderstandings of statistics (I think they are deliberate, hence "lies") and this constant pushing for PulseAudio to gain positive feedback loop that screws the statistics even more with "it's the default" effect (and to get free zero days on most Linux PCs). What does it tell me?
You already know what it tells me.

> Regarding disabling sound by default: I only brought it up because servers, VMs and containers generally don't need to have sound support. The sound module would add `alsaUtils` to the system closure and an `alsa-store` service which is not needed at all.

Put this way it does sound reasonable, but `alsaUtils` and `alsa-store` are not really "sound support".
Sometimes I, too, wish to disable `alsa-store` and make sound volumes deterministic (like always set them to 50% on boot).

But since NixOS currently has no way do switch flags to `false` without breaking configurations I'm strongly against any of this.

> It is my impression that right now we build most software with pulseaudio if it is supported. So why is that the case?

I have no idea (well, I have an idea, but you won't like my idea). SLNOS builds nothing with pulseaudio support and we are perfectly fine.

> For instance, I do actually have problems with the ALSA pulseaudio plugin if I'm streaming to remote pulseaudio servers over the network. You might say now that pulseaudio is of course broken but that is not helpful for me because the network streaming part of pulseaudio generally works really well for my use case.

Good for you. The one time I needed such a thing I made it with ALSA loopback sound device and `arecord | ssh -- aplay` in three minutes.
Gives proper authentication too. Just sayin'.

> Treating libpulseaudio like libGL sounds like interesting idea to explore. Does anyone know the libpulseaudio API well enough to know if we would run into trouble here? Does pressureaudio mock/implement the complete libpulseaudio API and are the ABIs compatible?
>
> Does anyone know if the libpulseaudio API exposes functionality that is needed and can't be implemented or emulated via the ALSA plugin?

Nobody knows `libpulseaudio` API well enough, not even the authors. It's enormous.

But, `apulse`/`libpressureaudio` seems to work with everything I tested (firefox, some other apps that have ALSA by default like mpv and cmus) and I heard it works with other common abusers of the Linux ecosystem like skype.

> As a compromise, why not go a similar route here as with the proposed solution to `sound.enable` by keeping the current `hardware.pulseaudio.enable` default (false) and add a line to the configuration.nix by `nixos-generate-config` to make new users more aware of what options are available?

I am going to be okay with that if we implement libGL treatment first and then write something like this to the `configuration.nix`:
```nix
# Enable PulseAudio daemon and point libpulse to libpulseaudio.
#
# hardware.pulseaudio.enable = true;
# 
# Note that you don't need to enable this to get either of
#
# - sound playback,
# - software sound mixing.
#
# It will out-of-the-box with ALSA.
#
# Also note that NixOS links against libpressureaudio instead of
# libpulseaudio by default. libpressureaudio implements libpulseaudio
# API over pure ALSA. This means all your `firefox`es and `skype`s will,
# too, work out-of-the-box without enabling the above daemon.
#
# Finally, note that libpressureaudio implements libpulseaudio API in 5%
# of the code of original PulseAudio (via `apulse`). This means that
# running PulseAudio daemon is a 20x security liability. Enable at your
# own risk.
#
# Use cases where you might want to enable PulseAudio daemon:
#
# - you want per-application volume and apps you use don't support it
#   with ALSA (most do, try it, grep their man for "softvol" if they try
#   to control Master/PCM volume by default), you don't want to manually
#   add per-application `softvol` sinks into your `asound.conf` for ALSA
#   apps that don't support softvol out-of-the-box and you don't want to
#   run jackd instead (works much better than PA, recommended if you
#   need a sound daemon).
# - you want sound over network and don't want to run jackd and touch
#   you `asound.conf`,
# - you want sound over Bluetooth and don't want to run jackd and touch
#   you `asound.conf`,
# - you need to have dynamic stream switching and don't want to run
#   jackd.

# Remove all PulseAudio support from your system by default (will cause
# a mass-rebuild). Use this if you are paranoid.
#
# nixpkgs.config.pulseaudio = false; 
#
# You can still run apps that require PulseAudio by wrapping them with
# `apulse` like `$ apulse app args`
#
# environment.systemPackages = [ pkgs.apulse ];
```
Btw, jackd, too, has two versions: jack1 and jack2, and jack2 is not the better one, it's just different. nixpkgs defaults to jack2, which I locally override to jack1 (because I like it better, it does all the same things I need, but doesn't require dbus). But their libs have the same API (unlike revisions of PA), so we could do the same libGL thing for jack too.
