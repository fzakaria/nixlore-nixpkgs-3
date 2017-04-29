From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 21:24:44 +0000
Message-ID: <25077.c298195534@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298195534
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Also, it doesn't work too well with other pro-audio software, adds
> perceptible latency and stutter.
>
> I thought it'd work well to mix pulseaudio and jackd using option 4 here:
> http://jackaudio.org/faq/pulseaudio_and_jack.html
>
> (Didn't test it)

Maybe that would work, but would you call this "works well with jack"?

Jack and ALSA play ok together with ALSA plugins. I can run jackd and
ALSA clients will just forward their io to jackd. But how am I to
reconfigure everything to switch from PA to jack when I want low-latency
sound? I kinda don't want to loose system notifications and stuff (what
if I were blind and used espeak for navigation?).

While I can imagine some crazy NixOS hackery that could make it kinda
work, I fail to see how that would be better than just going all-ALSA by
default.
