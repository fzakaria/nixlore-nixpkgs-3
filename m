From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Thu, 02 Nov 2017 23:25:51 +0000
Message-ID: <29250.c341587427@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-341587427
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orivej Desh <notifications@github.com> writes:

> (1) it obsoleted the need to configure sound by editing configuration
> files, which is particularly valuable for the users who don't know
> what pulseaudio or ALSA are;

I repeat. You don't need to know `.asoundrc` exists 99.9% of the time.

All proper GUI applications have their own ALSA device selectors for
playback and capture, and their own volume controls.

There's no need to edit `.asoundrc` unless

* you have two or more sound cards, the default one is incorrect and
  apps you use don't have the device selector (even then, you can add a
  kernel cmdline, or udev rule, env variable, and not `.asoundrc` line)

* you do device/channel remapping (see my comments above)

* or insert sound effects (think, echo) into your audio output.

> (and I was also quite happy when I could delete my `.asoundrc` instead
> of tweaking it for another application that did not play well with the
> current configuration);

Most likely you could as well just deleted your `.asoundrc` and it would
have worked with ALSA.

One upon a time I had such a problem too, but then I deleted my
copy-pasted from the Net `.asoundrc` and it just worked. Magic! I then
RTFMed ALSA docs and default configs and noticed that that random people
from the Net simply suck at configuring ALSA, which is why their
`.asoundrc` copy-paste usually doesn't work as expected. I switched to
using modifications of the default ALSA configs (they have everything
you will ever need) for my sound experiments, and all problems simply
vanished.

It is true that you had to configure `.asoundrc` (also `xorg.conf`) to
add dmix and solfvol stuff 10 years ago. People mostly forgot about xorg
now thanks to xrandr, but those broken ALSA configuration file snippets
still travel thru the Net, people mindlessly copy-paste them into their
`.asoundrc`s (when all they need 99.9% of the time is one line which
fixes the default sound card), ALSA does exactly what those snippets
ask, and people blame ALSA for it.

> (2) ditto for using the console to configure sound (`alsamixer`) and

Most desktop environments have their own ALSA mixers built-in. For a GUI
`alsamixer` see `aumix`.

> launch graphical applications: "If you want to switch between two
> sound cards without using application options you can do that with
> `ALSA_PCM_CARD` environment variable" — this is a ridiculous and
> terrible desktop experience.

See above, also see below.

> I should probably disable pulseaudio on my system and see how far it could go. The main usability issues I expect are that:

> - some applications will not be able to play or record audio (e.g. Skype)

Use `apulse`. Also, don't use Skype.

> - it will not remember per-application volume levels between application restarts
> - it will not have per-application volume controls at all

See the very top of this message. Use in-app volume control. Of course,
if the app sucks you can define a new softvol device in ALSA.

> - it will not have an easy way to switch between internal and HDMI sound cards

... without application restart when the app doesn't support it.

I agree that there might be a use-case here if you really need to switch
_all_ applications from internal to HDMI at once. Yes, ALSA was not made
for this. Use jackd. It will do it without adding any latency (!, really
absolutely zero, because jackd authors know their shit), unlike
PulseAudio.

> - it will not have an easy way to switch between internal and a USB
> sound card, and it will not switch back to internal when the USB card
> is disconnected

Either you could restart the app with the new device (e.g. you play
notifications or only some apps like LMMS over USB sound card) or its
the above use case and you should use jackd.

> - I won't be able to play sound on multiple sound cards at once
> without editing configuration files

Correct. Use jackd for that.

Personally, I prefer configuration files for this type of thing.
Configure once, use anytime. With GUI tools you have to click too much
to get the same old result every single time. Also, every sufficiently
powerful GUI configuration editor turns into a programming language. I
prefer to write programs in text editors, not to draw them with a mouse.

# Thoughts

Having said all of the above, I agree that ALSA is shitty, but not
because alsa-lib is shitty, but because userspace-to-kernel interface is
too complicated (I would've loved them to simply do OSS dsp's with
alsa-lib/jackd-lib on top for userspace mixing, but alas).

I also agree that it would've been nice to have very simple app-to-mixer
interface and to be able to manage all volumes both on the mixer and in
each app (they have to share control or else pro audio software that can
do programmatic volume control like LMMS will go moot), but alas.

IMHO, jackd (simple userspace code) on top of OSS3 (simple kernel API)
would've been pretty much ideal.

Putting PulseAudio (extremely complicated userspace code) on top ALSA
(complicated kernel API) doesn't help. Which is why I argue for not
making already bad situation worse.

Peter Hoeg <notifications@github.com> writes:

>> AFAIK ALSA does software mixing by default (when necessary) and in our configuration.
>
> Are you sure about that? As I recall we need to set up a dmix device for that to happen and I cannot find any config that does that.

Yes. You had to do that 10 years ago (see above). Today ALSA will
automagically setup dmix for cards that don't support hardware mixing
and softvol for cards that don't support hardware volume control. If it
does not for your card: its a bug and you should report it.

> The other points you make are very valid - assuming we want sound to just work, pulseaudio really is our only option at this point in time.

Assuming you're ok with it eating your frames and adding 300ms of
latency. Which I am not.

The only viable alternative to all this is jackd over OSS or ALSA hws
(which are, essentially, the same thing, but with million times more
code). But its one daemon more. And while it won't add latency it will
eat CPU cycles. Which is why I can't watch 720p videos with sound with
jackd on by Pentium 4, but I can with ALSA (yes, you can watch 720p fine
of P4 with mplayer). With PulseAudio even system notification sounds
laggg. (Why P4, you ask? Because it's a good usability test. If it works
fine on Pentium 4 it will work awesome on anything modern larger than a
thumb-drive-sized PC. I wish Firefox developers would test their shit on
P4. Its completely unusable now, which is why PaleMoon, whose authors
can't even code properly, is the only choice for low-power 32-bit
devices ATM.)
