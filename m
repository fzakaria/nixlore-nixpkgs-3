From: "tupo2" <tupo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Wed, 29 Nov 2023 17:13:56 +0000
Message-ID: <54387.c1832362686@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-1832362686
X-GitHub-Login: tupo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other workaround if PulseAudio is installed:

Edit the file `/usr/share/pulseaudio/alsa-mixer/paths/analog-output.conf.common` (on Debian)
Add or modify those element examples to not be altered by PulseAudio:
```
[Element Master]
switch = ignore
volume = ignore

[Element PCM]
switch = ignore
volume = ignore

[Element Front]
switch = ignore
volume = ignore
```
There is an equivalent for PipeWire.
