From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Sun, 14 Jul 2019 00:07:37 +0000
Message-ID: <64686.c511162455@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-511162455
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BadDecisionsAlex it's really strange that the PulseAudio ALSA plugin is not working for you. Are you on a Z390 chipset or other recent hardware? Give this a try:
`boot.kernelPackages = pkgs.linuxPackages_latest;`

I had multiple audio and graphical problems before doing that.

That said, I assume we should fix as before.
