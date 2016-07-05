From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Tue, 05 Jul 2016 19:26:41 +0000
Message-ID: <16713.c230577393@nixpkgs.nixlore.dev>
In-Reply-To: <16713@nixpkgs.nixlore.dev>
References: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713#issuecomment-230577393
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working for a while now. Then suddenly the music stopped, the button in pavucontrol I used to enable the network output disappeared and I saw this in the log:

```
Jul 05 21:13:09 ul30a pulseaudio[1190]: E: [pulseaudio] module-tunnel.c: Protocol error.
Jul 05 21:13:09 ul30a pulseaudio[1190]: E: [pulseaudio] module-tunnel.c: Protocol error.
Jul 05 21:13:20 ul30a pulseaudio[1190]: W: [pulseaudio] module-tunnel.c: Stream killed
Jul 05 21:13:21 ul30a pulseaudio[1190]: W: [pulseaudio] module-tunnel.c: Stream killed
Jul 05 21:19:55 ul30a pulseaudio[1190]: E: [pulseaudio] module-tunnel.c: Protocol error.
Jul 05 21:19:58 ul30a pulseaudio[1190]: E: [pulseaudio] module-tunnel.c: Protocol error.
```

Yep, upstream bug.

I waited a while hoping the button in pavucontrol would show again, but I'm afraid it requires a pulseaudio restart.
