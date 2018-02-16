From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 21:14:08 +0000
Message-ID: <35005.c366360085@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366360085
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:/ #29250 again? To recap it.

> - Bluetooth audio working with no additional config

It needs a couple of lines in `asoundrc` to make it work with ALSA. I would put them into nixos ALSA module, but I don't have a headset to test.
See #29250.

> - Mixing for multiple applications supported by default

Supported by default in ALSA since a decade ago. See #29250.

> - Application volumes easily controlled individually (pavucontrol)

Supported by most applications using ALSA, can be emulated with softvol sink for applications that don't. See #29250.

> This:
>  - can still be disabled by people who think pulseaudio is the devil and wish to banish every trace of it from their system

Normal playback works flawlessly on all versions of firefox in master (after #35047).

This PR helps one specific use case at the cost of linking with a huge insecure lib.

>  - will still use a fake pulseaudio implementation like apulse if given such
>  - will still use firefox's buggy disabled-by-default-upstream ALSA support if pulseaudio is unavailable (this is probably undesirable though, in favour of falling back to apulse or pressureaudio?)

Right, but this PR doesn't integrate any of that. One buggy WebRTC with a simple solution is better that a whole 150K lines of security issues what is `libpulseaudio`.

> This seems to be an opinion shared by most others who have expressed any opinion here (see "thumbs up"s on the initial post; kind of a naff way of gathering opinions since it's only accessible via the web interface but hey).

"Likes" are not votes and definitely not peer-review. I hate that feature and wish github never added it. 

I think we should seriously discuss going in the other direction: #35041 (read the discussion! don't simply complain about the patches, they are there to make a point), this I will fix with `apulse`/`pressureaudio` (currently, its number 3 on my NixOS TODO).
