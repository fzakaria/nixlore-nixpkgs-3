From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 22:17:55 +0000
Message-ID: <25077.c298197968@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298197968
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Jack and ALSA play ok together with ALSA plugins. I can run jackd and
>ALSA clients will just forward their io to jackd. But how am I to
>reconfigure everything to switch from PA to jack when I want low-latency
>sound? I kinda don't want to loose system notifications and stuff (what
>if I were blind and used espeak for navigation?).

Ah, right, NixOS runs system-wide PulseAudio by default, I only hope 
that gets declared unsafe at some point.

I still expect that other UID's PulseAudio shouldn't be that bad for 
latency.
