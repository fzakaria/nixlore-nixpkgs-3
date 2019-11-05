From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Spotify 1.0.96.181 -> 1.1.10.546
Date: Tue, 05 Nov 2019 20:53:54 +0000
Message-ID: <72596.c550015283@nixpkgs.nixlore.dev>
In-Reply-To: <72596@nixpkgs.nixlore.dev>
References: <72596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72596#issuecomment-550015283
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading through #65602, I got it to work with pulseaudio with this: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517833663, effectivly just adding `libpulseaudio` to the deps.

My pulseaudio config is this:
```
hardware.pulseaudio = {
  enable = true;
  package = pkgs.pulseaudioFull;
};
```

I could somewhat get it to work with alsa, but not good. I did not get any audio from other apps when running spotify with that... and it only started playing when I stopped everything else which produced audio. Using pulseaudio is a more stable experience for me.

@timokau @angristan @ajs124 Could you test if this works for you?
