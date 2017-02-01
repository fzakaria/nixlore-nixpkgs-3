From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 01:42:04 +0000
Message-ID: <22324.c276549700@nixpkgs.nixlore.dev>
In-Reply-To: <22324@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#issuecomment-276549700
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really? I never saw PA in my Backends... Only GStreamer and VLC.

GStreamer and VLC are Phonon backends; they decode media for Phonon. Phonon still needs a way to communicate with your hardware, either ALSA or PulseAudio.

> If you are running KDE, pulseaudio will already be pulled in.

Only `libpulseaudio`, which is a small library, not the entire PulseAudio server.

Please do not add a PulseAudio dependency to `kmix`. PulseAudio users should use `plasma-pa` which is the replacement for `kmix`. It is installed by default when PulseAudio is enabled on NixOS.
