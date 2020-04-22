From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Wed, 22 Apr 2020 21:51:59 +0000
Message-ID: <74742.c618059835@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-618059835
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into some problems again, I'm not sure if I have some misconfigured services or what.

I was getting errors for module loading like
`pactl load-module module-jack-sink channels=2`
causing this in pulse:
```
Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >Cannot read socket fd = 55 err = No such file or directory<                                                                                                                         │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >CheckRes error<                                                                                                                                                                     │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >Could not read result type = 22<                                                                                                                                                    │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >Client name = PulseAudio JACK Sink conflits with another running client<                                                                                                            │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >Cannot connect to the server<                                                                                                                                                       │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >JackShmReadWritePtr1::~JackShmReadWritePtr1 - Init not done for -1, skipping unlock<                                                                                                │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-sink.c: JACK error >JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock<                                                                                                  │
│Apr 22 22:41:54 nixos pulseaudio[31229]: E: [pulseaudio] module-jack-sink.c: jack_client_open() failed.                                                                                                                                                                      │
│Apr 22 22:41:54 nixos pulseaudio[31229]: E: [pulseaudio] module.c: Failed to load module "module-jack-sink" (argument: "channels=2"): initialization failed.                                                                                                                 │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >Cannot read socket fd = 55 err = No such file or directory<                                                                                                                       │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >CheckRes error<                                                                                                                                                                   │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >Could not read result type = 22<                                                                                                                                                  │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >Client name = PulseAudio JACK Source conflits with another running client<                                                                                                        │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >Cannot connect to the server<                                                                                                                                                     │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >JackShmReadWritePtr1::~JackShmReadWritePtr1 - Init not done for -1, skipping unlock<                                                                                              │
│Apr 22 22:41:54 nixos pulseaudio[31229]: W: [pulseaudio] module-jack-source.c: JACK error >JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock< 
```
and this in jackd:
```
    Unknown request 1936487760
    Unknown request 1685406053
    Unknown request 1243639657
    Unknown request 541803329
    Unknown request 1802398035
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 2048
    Unknown request 0
    Unknown request 0
    Unknown request 0
    Unknown request 256
    Cannot read socket fd = 12 err = Success
```
Running everything manually, from a nix-shell seems to work;

`nix-shell -I nixpkgs=channel:nixos-unstable -p pulseaudioFull libjack2 jack2 -v  `

- Anyway, I ran pulseaudio manually (after stopping the systemd user service)
`pulseaudio -vvvv --daemonize=no`
- and copied the command out of the qjackctl log,
`jackd -r -p2048 -dalsa -dhw:PCH -r48000 -p1024 -n2`
- and then ran qjackctl (it seems to detect jack is already running?)

Edit: Uhhh....but with this setup somehow the only outputs things see are the JACK output. So I think this ends up routing pulse through JACK (or not?)... And mumble doesn't see pulse (jack support *is* compiled in), so things still end up broken. I don't know how these things interface with eachother.
Edit2: looks like that had something to do with ~/.config/pulse
Edit3: **I didn't check which version to pin to or what the root cause is, but you need to be on a (at the time of this post) unstable channel for this to work**
