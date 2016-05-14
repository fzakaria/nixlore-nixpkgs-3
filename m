From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openRA: Crash on start
Date: Sat, 14 May 2016 22:17:17 +0000
Message-ID: <15456.c219254603@nixpkgs.nixlore.dev>
In-Reply-To: <15456@nixpkgs.nixlore.dev>
References: <15456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15456#issuecomment-219254603
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ALSA lib pcm_dmix.c:1029:(snd_pcm_dmix_open) unable to open slave
AL lib: (EE) ALCplaybackAlsa_open: Could not open playback device 'default': Device or resource busy
```

Looks like something blocks your ALSA device. I don't remember those things well (I use PulseAudio today) but maybe software mixer doesn't kick in?
