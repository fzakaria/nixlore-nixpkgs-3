From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 17:59:32 +0000
Message-ID: <25077.c298184401@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298184401
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Your patch basically says "to have sound you should use pulseaudio by
>default". This is incorrect.
>
>Firstly, nixpkgs uses `nixpkgs.config.pulseaudio` option in most places
>to decide whenever pulseaudio should be used by default. The correct way
>to implement your desired behavior is to set `nixpkgs.config.pulseaudio
>= true;` when `hardware.pulseaudio` is enabled.
>
>Current implementation just forces everyone to run another Poettering
>invention by default. No, thank you.

Well, PulseAudio is at least better at coexistence than systemd…

It is clear that Firefox is going to drop any support for ALSA real soon
now, so I wrote a few scripts to make sure PulseAudio is launched when 
Firefox is, and I was relieved that normal ALSA-using software like 
MPlayer doesn't suffer.

(I do not run mainline NixOS purely because systemd breaks parts of my
desired workflow)

>Secondly, you don't even need to run PulseAudio to have PulseAudio-only
>programs (f*ck those, btw) work as witnessed by
>https://github.com/i-rinat/apulse

The problem is that PulseAudio — like all software by this author — is
a moving target with unpredictable API changes. For example, to make
apulse work wiht Firefox you need to implement some more random 
libpulseaudio functions (we do have apulse in NixPkgs, but it is not 
enough to run Firefox default build, and I haven't found any fork of
apulse that would be large enough).
