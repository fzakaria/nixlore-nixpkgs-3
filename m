From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Thu, 02 Nov 2017 03:52:07 +0000
Message-ID: <29250.c341310719@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-341310719
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one key feature we need from pulseaudio is mixing for which we will need a piece of software for all the hardware that doesn't support hardware mixing.

AFAIK ALSA does software mixing by default (when necessary) and in our configuration.

I should probably disable pulseaudio on my system and see how far it could go. The main usability issues I expect are that:
- some applications will not be able to play or record audio (e.g. Skype)
- it will not remember per-application volume levels between application restarts
- it will not have per-application volume controls at all
- it will not have an easy way to switch between internal and HDMI sound cards
- it will not have an easy way to switch between internal and a USB sound card, and it will not switch back to internal when the USB card is disconnected
- I won't be able to play one audio stream on multiple sound cards at once without editing configuration files
