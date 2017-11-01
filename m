From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Wed, 01 Nov 2017 03:07:48 +0000
Message-ID: <29250.c340965844@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-340965844
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like most people are in agreement that pulse audio as the default isn't a good idea

With 4 people against and 4 for the default pulseaudio (counting comments and likes) this question is not decided; this shows only the lack of interest. Personally I'm for pulseaudio by default because (1) it obsoleted the need to configure sound by editing configuration files, which is particularly valuable for the users who don't know what pulseaudio or ALSA are; (and I was also quite happy when I could delete my `.asoundrc` instead of tweaking it for another application that did not play well with the current configuration); (2) ditto for using the console to configure sound (`alsamixer`) and launch graphical applications: "If you want to switch between two sound cards without using application options you can do that with `ALSA_PCM_CARD` environment variable" — this is a ridiculous and terrible desktop experience.

> we need some documentation for enabling pulse audio

Do you mean a new section in the NixOS manual about the audio configuration? The option `hardware.pulseaudio.enable` is certainly [documented](https://nixos.org/nixos/manual/options.html#opt-hardware.pulseaudio.enable).
