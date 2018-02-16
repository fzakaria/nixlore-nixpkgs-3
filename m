From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 19:59:06 +0000
Message-ID: <35005.c366342648@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366342648
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway… I daresay pulseaudio is still the path of least resistance for someone to get audio working the way they're most likely to want it:

- Bluetooth audio working with no additional config
- Mixing for multiple applications supported by default
- Application volumes easily controlled individually (pavucontrol)

So I'm still in favour of having this merged, to provide firefox with a real and complete implementation of the API [it targets and supports exclusively](https://bugzilla.mozilla.org/show_bug.cgi?id=1345661) by default. This:
 - can still be disabled by people who think pulseaudio is the devil and wish to banish every trace of it from their system
 - will still use a fake pulseaudio implementation like apulse if given such
 - will still use firefox's buggy disabled-by-default-upstream ALSA support if pulseaudio is unavailable (this is probably undesirable though, in favour of falling back to apulse or pressureaudio?)
 - fixes the bug which was the actual reason I opened this PR in the first place

This seems to be an opinion shared by most others who have expressed any opinion here (see "thumbs up"s on the initial post; kind of a naff way of gathering opinions since it's only accessible via the web interface but hey).

One Day™ I'll probably switch to pure-alsa myself…
