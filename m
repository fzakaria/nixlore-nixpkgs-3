From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Mon, 12 Feb 2018 02:00:31 +0000
Message-ID: <34822.c364813227@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-364813227
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a work-around: use PulseAudio.

`hardware.pulseaudio.enable = true;`

The above will also set up an ALSA plugin which routes all audio to PulseAudio. Then of course PulseAudio needs to be configured to use the ALSA device you want.
